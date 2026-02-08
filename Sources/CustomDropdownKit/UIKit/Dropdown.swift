//
//  Dropdown.swift
//  CustomDropdownKit
//
//  Created by Navneet Kumar on 04/02/26.
//  Copyright © 2026 navneet9898. All rights reserved.
//

import UIKit

/// Main dropdown class that handles presentation and selection
public final class Dropdown: NSObject {
    
    // MARK: - Public Properties
    
    /// The items to display in the dropdown
    public var items: [DropdownItem] = [] {
        didSet {
            tableView.reloadData()
            updateDropdownFrame()
        }
    }
    
    /// Currently selected items
    public private(set) var selectedItems: [DropdownItem] = []
    
    /// Configuration for appearance and behavior
    public var configuration: DropdownConfiguration {
        didSet {
            applyConfiguration()
        }
    }
    
    /// Whether the dropdown is currently visible
    public private(set) var isVisible: Bool = false
    
    /// Callback when selection changes
    public var selectionChanged: (([DropdownItem]) -> Void)?
    
    /// Callback when dropdown will show
    public var willShow: (() -> Void)?
    
    /// Callback when dropdown did show
    public var didShow: (() -> Void)?
    
    /// Callback when dropdown will hide
    public var willHide: (() -> Void)?
    
    /// Callback when dropdown did hide
    public var didHide: (() -> Void)?
    
    // MARK: - Private Properties
    
    private weak var anchor: DropdownAnchor?
    private var containerView: UIView?
    private var backgroundDismissView: UIView?
    
    private lazy var tableView: UITableView = {
        let table = UITableView(frame: .zero, style: .plain)
        table.delegate = self
        table.dataSource = self
        table.register(DropdownTableViewCell.self, forCellReuseIdentifier: DropdownTableViewCell.reuseIdentifier)
        table.separatorInset = .zero
        table.showsVerticalScrollIndicator = true
        table.bounces = true
        return table
    }()
    
    private var keyboardHeight: CGFloat = 0
    
    // MARK: - Initialization
    
    /// Creates a new dropdown with optional configuration
    /// - Parameter configuration: The configuration to use (defaults to .default)
    public init(configuration: DropdownConfiguration = .default) {
        self.configuration = configuration
        super.init()
        setupKeyboardObservers()
    }
    
    deinit {
        NotificationCenter.default.removeObserver(self)
    }
    
    // MARK: - Public Methods
    
    /// Anchors the dropdown to a view
    /// - Parameter anchor: The anchor to attach to
    public func anchor(to anchor: DropdownAnchor) {
        self.anchor = anchor
    }
    
    /// Shows the dropdown
    public func show() {
        guard let anchor = anchor else {
            print("CustomDropdownKit: No anchor set. Call anchor(to:) first.")
            return
        }
        
        guard !isVisible else { return }
        
        willShow?()
        
        guard let window = anchor.anchorView.window else {
            print("CustomDropdownKit: Anchor view is not in a window hierarchy.")
            return
        }
        
        setupContainerView(in: window)
        setupBackgroundDismissView(in: window)
        
        isVisible = true
        
        if configuration.animatesPresentation {
            animateShow()
        } else {
            containerView?.alpha = 1
            didShow?()
        }
    }
    
    /// Dismisses the dropdown
    public func dismiss() {
        guard isVisible else { return }
        
        willHide?()
        
        if configuration.animatesPresentation {
            animateDismiss()
        } else {
            cleanup()
            didHide?()
        }
    }
    
    /// Selects an item programmatically
    /// - Parameter item: The item to select
    public func select(item: DropdownItem) {
        guard items.contains(item), item.isEnabled else { return }
        toggleSelection(item: item)
    }
    
    /// Selects items by their IDs
    /// - Parameter ids: The IDs of items to select
    public func select(byIds ids: [String]) {
        let itemsToSelect = items.filter { ids.contains($0.id) && $0.isEnabled }
        for item in itemsToSelect {
            if !selectedItems.contains(item) {
                toggleSelection(item: item)
            }
        }
    }
    
    /// Clears all selections
    public func clearSelection() {
        selectedItems.removeAll()
        tableView.reloadData()
        notifySelectionChange()
    }
    
    /// Reloads the dropdown data
    public func reloadData() {
        tableView.reloadData()
    }
    
    // MARK: - Private Methods
    
    private func setupKeyboardObservers() {
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(keyboardWillShow(_:)),
            name: UIResponder.keyboardWillShowNotification,
            object: nil
        )
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(keyboardWillHide(_:)),
            name: UIResponder.keyboardWillHideNotification,
            object: nil
        )
    }
    
    @objc private func keyboardWillShow(_ notification: Notification) {
        guard configuration.keyboardAware,
              let keyboardFrame = notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect else {
            return
        }
        keyboardHeight = keyboardFrame.height
        if isVisible {
            updateDropdownFrame()
        }
    }
    
    @objc private func keyboardWillHide(_ notification: Notification) {
        keyboardHeight = 0
        if isVisible {
            updateDropdownFrame()
        }
    }
    
    private func setupContainerView(in window: UIWindow) {
        let container = UIView()
        container.backgroundColor = configuration.backgroundColor
        container.layer.cornerRadius = configuration.cornerRadius
        container.clipsToBounds = true
        
        if configuration.showsShadow {
            container.layer.masksToBounds = false
            container.layer.shadowColor = configuration.shadowColor.cgColor
            container.layer.shadowOpacity = configuration.shadowOpacity
            container.layer.shadowRadius = configuration.shadowRadius
            container.layer.shadowOffset = configuration.shadowOffset
        }
        
        container.addSubview(tableView)
        tableView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: container.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: container.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: container.bottomAnchor)
        ])
        
        window.addSubview(container)
        containerView = container
        
        applyConfiguration()
        updateDropdownFrame()
        
        container.alpha = 0
    }
    
    private func setupBackgroundDismissView(in window: UIWindow) {
        guard configuration.dismissOnTapOutside else { return }
        
        let dismissView = UIView(frame: window.bounds)
        dismissView.backgroundColor = .clear
        dismissView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(backgroundTapped))
        dismissView.addGestureRecognizer(tapGesture)
        
        window.insertSubview(dismissView, belowSubview: containerView!)
        backgroundDismissView = dismissView
    }
    
    @objc private func backgroundTapped() {
        dismiss()
    }
    
    private func updateDropdownFrame() {
        guard let anchor = anchor, let container = containerView, let window = anchor.anchorView.window else { return }
        
        let anchorFrame = anchor.anchorView.convert(anchor.anchorView.bounds, to: window)
        let dropdownWidth = configuration.width ?? anchorFrame.width
        
        // Calculate content height
        let contentHeight = CGFloat(items.count) * configuration.rowHeight
        let maxAllowedHeight = configuration.maxHeight ?? (window.bounds.height - 100)
        let dropdownHeight = min(contentHeight, maxAllowedHeight)
        
        // Determine direction
        let direction = calculateDirection(anchorFrame: anchorFrame, dropdownHeight: dropdownHeight, in: window)
        
        var dropdownY: CGFloat
        switch direction {
        case .bottom:
            dropdownY = anchorFrame.maxY + configuration.anchorOffset
        case .top:
            dropdownY = anchorFrame.minY - dropdownHeight - configuration.anchorOffset
        case .automatic:
            dropdownY = anchorFrame.maxY + configuration.anchorOffset
        }
        
        // Adjust for keyboard if needed
        if configuration.keyboardAware && keyboardHeight > 0 {
            let maxY = window.bounds.height - keyboardHeight - 8
            if dropdownY + dropdownHeight > maxY {
                dropdownY = anchorFrame.minY - dropdownHeight - configuration.anchorOffset
            }
        }
        
        // Ensure dropdown stays within window bounds
        dropdownY = max(8, min(dropdownY, window.bounds.height - dropdownHeight - 8))
        
        let dropdownX = anchorFrame.minX + (anchorFrame.width - dropdownWidth) / 2
        let adjustedX = max(8, min(dropdownX, window.bounds.width - dropdownWidth - 8))
        
        container.frame = CGRect(x: adjustedX, y: dropdownY, width: dropdownWidth, height: dropdownHeight)
    }
    
    private func calculateDirection(anchorFrame: CGRect, dropdownHeight: CGFloat, in window: UIWindow) -> DropdownDirection {
        switch configuration.preferredDirection {
        case .top:
            return .top
        case .bottom:
            return .bottom
        case .automatic:
            let spaceBelow = window.bounds.height - anchorFrame.maxY - keyboardHeight
            let spaceAbove = anchorFrame.minY
            
            if spaceBelow >= dropdownHeight {
                return .bottom
            } else if spaceAbove >= dropdownHeight {
                return .top
            } else {
                return spaceBelow >= spaceAbove ? .bottom : .top
            }
        }
    }
    
    private func applyConfiguration() {
        tableView.backgroundColor = configuration.backgroundColor
        tableView.separatorStyle = configuration.showsSeparators ? .singleLine : .none
        tableView.separatorColor = configuration.separatorColor
        tableView.rowHeight = configuration.rowHeight
    }
    
    private func animateShow() {
        containerView?.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
        
        UIView.animate(
            withDuration: configuration.animationDuration,
            delay: 0,
            usingSpringWithDamping: 0.8,
            initialSpringVelocity: 0.5,
            options: .curveEaseOut
        ) {
            self.containerView?.alpha = 1
            self.containerView?.transform = .identity
        } completion: { _ in
            self.didShow?()
        }
    }
    
    private func animateDismiss() {
        UIView.animate(
            withDuration: configuration.animationDuration * 0.8,
            delay: 0,
            options: .curveEaseIn
        ) {
            self.containerView?.alpha = 0
            self.containerView?.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
        } completion: { _ in
            self.cleanup()
            self.didHide?()
        }
    }
    
    private func cleanup() {
        backgroundDismissView?.removeFromSuperview()
        backgroundDismissView = nil
        containerView?.removeFromSuperview()
        containerView = nil
        isVisible = false
    }
    
    private func toggleSelection(item: DropdownItem) {
        guard item.isEnabled else { return }
        
        switch configuration.selectionMode {
        case .single:
            selectedItems = [item]
            if configuration.dismissOnSelection {
                dismiss()
            }
            
        case .multiple(let max):
            if let index = selectedItems.firstIndex(of: item) {
                selectedItems.remove(at: index)
            } else if max == nil || selectedItems.count < max! {
                selectedItems.append(item)
            }
        }
        
        tableView.reloadData()
        notifySelectionChange()
    }
    
    private func notifySelectionChange() {
        anchor?.didUpdateSelection(selectedItems)
        selectionChanged?(selectedItems)
    }
}

// MARK: - UITableViewDataSource

extension Dropdown: UITableViewDataSource {
    
    public func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        items.count
    }
    
    public func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: DropdownTableViewCell.reuseIdentifier,
            for: indexPath
        ) as? DropdownTableViewCell else {
            return UITableViewCell()
        }
        
        let item = items[indexPath.row]
        let isSelected = selectedItems.contains(item)
        cell.configure(with: item, isSelected: isSelected, configuration: configuration)
        
        return cell
    }
}

// MARK: - UITableViewDelegate

extension Dropdown: UITableViewDelegate {
    
    public func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let item = items[indexPath.row]
        toggleSelection(item: item)
    }
    
    public func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        configuration.rowHeight
    }
}
