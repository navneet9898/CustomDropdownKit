//
//  UIView+Extensions.swift
//  CustomDropdownKit
//
//  Created by Navneet Kumar on 04/02/26.
//  Copyright © 2026 navneet9898. All rights reserved.
//

import UIKit

// MARK: - UIView Dropdown Extensions

public extension UIView {
    
    private struct AssociatedKeys {
        static var dropdown = "customDropdownKit_dropdown"
    }
    
    /// Associated dropdown instance for this view
    var associatedDropdown: Dropdown? {
        get {
            objc_getAssociatedObject(self, &AssociatedKeys.dropdown) as? Dropdown
        }
        set {
            objc_setAssociatedObject(
                self,
                &AssociatedKeys.dropdown,
                newValue,
                .OBJC_ASSOCIATION_RETAIN_NONATOMIC
            )
        }
    }
    
    /// Shows a dropdown anchored to this view
    /// - Parameters:
    ///   - items: Items to display
    ///   - configuration: Configuration options
    ///   - onSelection: Selection callback
    /// - Returns: The created Dropdown instance
    @discardableResult
    func showDropdown(
        items: [DropdownItem],
        configuration: DropdownConfiguration = .default,
        onSelection: @escaping ([DropdownItem]) -> Void
    ) -> Dropdown {
        // Dismiss existing dropdown if any
        associatedDropdown?.dismiss()
        
        let dropdown = Dropdown(configuration: configuration)
        dropdown.items = items
        dropdown.selectionChanged = onSelection
        dropdown.anchor(to: self)
        dropdown.show()
        
        associatedDropdown = dropdown
        
        return dropdown
    }
    
    /// Dismisses any dropdown associated with this view
    func dismissDropdown() {
        associatedDropdown?.dismiss()
        associatedDropdown = nil
    }
}

// MARK: - UITextField Dropdown Extensions

public extension UITextField {
    
    /// Shows a dropdown when the text field becomes first responder
    /// - Parameters:
    ///   - items: Items to display
    ///   - configuration: Configuration options
    ///   - onSelection: Selection callback
    /// - Returns: The created Dropdown instance
    @discardableResult
    func setupDropdown(
        items: [DropdownItem],
        configuration: DropdownConfiguration = .default,
        onSelection: @escaping ([DropdownItem]) -> Void
    ) -> Dropdown {
        let dropdown = Dropdown(configuration: configuration)
        dropdown.items = items
        dropdown.anchor(to: self)
        
        dropdown.selectionChanged = { [weak self] selectedItems in
            if let firstItem = selectedItems.first {
                self?.text = firstItem.title
            }
            onSelection(selectedItems)
        }
        
        associatedDropdown = dropdown
        
        return dropdown
    }
}

// MARK: - UIButton Dropdown Extensions

public extension UIButton {
    
    /// Sets up a dropdown that shows when the button is tapped
    /// - Parameters:
    ///   - items: Items to display
    ///   - configuration: Configuration options
    ///   - onSelection: Selection callback
    /// - Returns: The created Dropdown instance
    @discardableResult
    func setupDropdown(
        items: [DropdownItem],
        configuration: DropdownConfiguration = .default,
        onSelection: @escaping ([DropdownItem]) -> Void
    ) -> Dropdown {
        let dropdown = Dropdown(configuration: configuration)
        dropdown.items = items
        dropdown.anchor(to: self)
        dropdown.selectionChanged = onSelection
        
        associatedDropdown = dropdown
        
        addTarget(self, action: #selector(dropdownButtonTapped), for: .touchUpInside)
        
        return dropdown
    }
    
    @objc private func dropdownButtonTapped() {
        if let dropdown = associatedDropdown {
            if dropdown.isVisible {
                dropdown.dismiss()
            } else {
                dropdown.show()
            }
        }
    }
}
