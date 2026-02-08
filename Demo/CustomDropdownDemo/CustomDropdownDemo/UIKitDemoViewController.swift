//
//  UIKitDemoViewController.swift
//  CustomDropdownDemo
//
//  Created by Navneet Kumar on 04/02/26.
//  Copyright © 2026 navneet9898. All rights reserved.
//

import UIKit
import CustomDropdownKit

class UIKitDemoViewController: UIViewController {
    
    // MARK: - Properties
    
    private let scrollView = UIScrollView()
    private let contentStack = UIStackView()
    
    // Dropdowns
    private var basicDropdown: Dropdown!
    private var multiSelectDropdown: Dropdown!
    private var customStyleDropdown: Dropdown!
    
    
    // MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    // MARK: - UI Setup
    
    private func setupUI() {
        title = "UIKit Demo"
        view.backgroundColor = .systemBackground
        
        // Setup scroll view
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrollView)
        
        // Setup content stack
        contentStack.axis = .vertical
        contentStack.spacing = 32
        contentStack.translatesAutoresizingMaskIntoConstraints = false
        scrollView.addSubview(contentStack)
        
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            contentStack.topAnchor.constraint(equalTo: scrollView.topAnchor, constant: 20),
            contentStack.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor, constant: 20),
            contentStack.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor, constant: -20),
            contentStack.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor, constant: -20),
            contentStack.widthAnchor.constraint(equalTo: scrollView.widthAnchor, constant: -40),
        ])
        
        // Add demo sections
        addBasicDropdownSection()
        addMultiSelectSection()
        addTextFieldSection()
        addTwoColumnSection()
        addCustomStyleSection()
    }
    
    // MARK: - Basic Dropdown Section
    
    private func addBasicDropdownSection() {
        let section = createSectionView(title: "Basic Dropdown")
        
        let button = createDemoButton(title: "Select a Fruit")
        section.addArrangedSubview(button)
        
        let resultLabel = createResultLabel()
        section.addArrangedSubview(resultLabel)
        
        basicDropdown = Dropdown()
        basicDropdown.items = SampleData.fruits
        basicDropdown.anchor(to: button)
        
        basicDropdown.selectionChanged = { [weak resultLabel] items in
            resultLabel?.text = "Selected: \(items.first?.title ?? "None")"
        }
        
        button.addTarget(self, action: #selector(basicDropdownTapped), for: .touchUpInside)
        
        contentStack.addArrangedSubview(section)
    }
    
    @objc private func basicDropdownTapped() {
        basicDropdown.show()
    }
    
    // MARK: - Multi-Select Section
    
    private func addMultiSelectSection() {
        let section = createSectionView(title: "Multi-Selection (Max 3)")
        
        let button = createDemoButton(title: "Select Countries")
        section.addArrangedSubview(button)
        
        let resultLabel = createResultLabel()
        section.addArrangedSubview(resultLabel)
        
        var config = DropdownConfiguration()
        config.selectionMode = .multiple(max: 3)
        config.dismissOnSelection = false
        
        multiSelectDropdown = Dropdown(configuration: config)
        multiSelectDropdown.items = SampleData.countries
        multiSelectDropdown.anchor(to: button)
        
        multiSelectDropdown.selectionChanged = { [weak resultLabel, weak button] items in
            let names = items.map { $0.title }.joined(separator: ", ")
            resultLabel?.text = "Selected: \(names.isEmpty ? "None" : names)"
            button?.setTitle(items.isEmpty ? "Select Countries" : "\(items.count) selected", for: .normal)
        }
        
        button.addTarget(self, action: #selector(multiSelectTapped), for: .touchUpInside)
        
        contentStack.addArrangedSubview(section)
    }
    
    @objc private func multiSelectTapped() {
        if multiSelectDropdown.isVisible {
            multiSelectDropdown.dismiss()
        } else {
            multiSelectDropdown.show()
        }
    }
    
    // MARK: - TextField Section
    
    private func addTextFieldSection() {
        let section = createSectionView(title: "TextField Multi-Select")
        
        let textField = createDropdownTextField(placeholder: "Tap to select multiple...", arrowColor: .systemBlue)
        section.addArrangedSubview(textField)
        
        // Toggle to show/hide selected label
        let showSelectedLabel = true  // Set to false to hide
        
        let resultLabel = createResultLabel()
        resultLabel.isHidden = !showSelectedLabel
        section.addArrangedSubview(resultLabel)
        
        // Customizable config for TextField dropdown
        var config = DropdownConfiguration()
        
        // Selection mode: .single or .multiple(max: nil) for unlimited, .multiple(max: 3) for limit
        config.selectionMode = .multiple(max: nil)
        config.dismissOnSelection = false  // Keep open for multi-select
        
        // Custom selected row appearance
        config.selectedBackgroundColor = UIColor.systemBlue.withAlphaComponent(0.15)
        config.checkmarkColor = .systemBlue
        
        // Custom row styling
        config.rowHeight = 48
        config.cornerRadius = 10
        
        let dropdown = Dropdown(configuration: config)
        dropdown.items = SampleData.fruits
        dropdown.anchor(to: textField)
        
        dropdown.selectionChanged = { [weak textField, weak resultLabel] items in
            // Show comma-separated values in text field
            let selectedTitles = items.map { $0.title }.joined(separator: ", ")
            textField?.text = selectedTitles.isEmpty ? nil : selectedTitles
            resultLabel?.text = "Selected: \(items.count) item(s)"
        }
        
        textField.associatedDropdown = dropdown
        
        // Show dropdown on tap (textfield or arrow)
        textField.addTarget(self, action: #selector(textFieldTapped(_:)), for: .editingDidBegin)
        
        contentStack.addArrangedSubview(section)
    }
    
    @objc private func textFieldTapped(_ textField: UITextField) {
        textField.resignFirstResponder()
        textField.associatedDropdown?.show()
    }
    
    @objc private func arrowTapped(_ sender: UITapGestureRecognizer) {
        // Find parent textField
        if let containerView = sender.view,
           let textField = containerView.superview as? UITextField {
            textField.resignFirstResponder()
            if let dropdown = textField.associatedDropdown {
                if dropdown.isVisible {
                    dropdown.dismiss()
                } else {
                    dropdown.show()
                }
            }
        }
    }
    
    // MARK: - Two Column Section
    
    private func addTwoColumnSection() {
        let section = createSectionView(title: "Two-Column Layout")
        
        let textField = createDropdownTextField(placeholder: "Select feeding...", arrowColor: .systemGreen)
        section.addArrangedSubview(textField)
        
        var config = DropdownConfiguration()
        config.selectionMode = .single
        config.selectedBackgroundColor = UIColor.systemGreen.withAlphaComponent(0.15)
        config.checkmarkColor = .systemGreen
        config.rowHeight = 50
        
        // Column layout settings
        config.showsDetailColumn = true  // Set to false for single column
        
        // Title column (left) settings
        config.titleTextAlignment = .left
        config.titleFont = .systemFont(ofSize: 16, weight: .medium)
        
        // Detail column (right) settings
        config.detailTextAlignment = .right
        config.detailFont = .systemFont(ofSize: 14, weight: .regular)
        
        let dropdown = Dropdown(configuration: config)
        dropdown.items = SampleData.feedings
        dropdown.anchor(to: textField)
        
        dropdown.selectionChanged = { [weak textField] items in
            if let item = items.first {
                guard let textField = textField else { return }
                
                let title = item.title
                let detail = item.detailText ?? ""
                
                // Create attributed string with tab for alignment
                let paragraphStyle = NSMutableParagraphStyle()
                let tabStop = NSTextTab(textAlignment: .right, location: textField.bounds.width - 50)
                paragraphStyle.tabStops = [tabStop]
                
                let attributedText = NSMutableAttributedString(
                    string: "\(title)\t\(detail)",
                    attributes: [
                        .paragraphStyle: paragraphStyle,
                        .font: UIFont.systemFont(ofSize: 16)
                    ]
                )
                
                textField.attributedText = attributedText
            }
        }
        
        textField.associatedDropdown = dropdown
        textField.addTarget(self, action: #selector(textFieldTapped(_:)), for: .editingDidBegin)
        
        contentStack.addArrangedSubview(section)
    }
    
    // MARK: - Custom Style Section
    
    private func addCustomStyleSection() {
        let section = createSectionView(title: "Custom Styled Dropdown")
        
        let button = createDemoButton(title: "Select a Color")
        button.backgroundColor = .systemIndigo
        section.addArrangedSubview(button)
        
        let resultLabel = createResultLabel()
        section.addArrangedSubview(resultLabel)
        
        var config = DropdownConfiguration()
        config.backgroundColor = .systemIndigo.withAlphaComponent(0.95)
        config.textColor = .white
        config.selectedBackgroundColor = .systemGreen.withAlphaComponent(0.3)
        config.checkmarkColor = .white
        config.cornerRadius = 16
        config.rowHeight = 50
        config.shadowOpacity = 0.3
        config.shadowRadius = 12
        
        customStyleDropdown = Dropdown(configuration: config)
        customStyleDropdown.items = SampleData.colors
        customStyleDropdown.anchor(to: button)
        
        customStyleDropdown.selectionChanged = { [weak resultLabel] items in
            resultLabel?.text = "Selected: \(items.first?.title ?? "None")"
        }
        
        button.addTarget(self, action: #selector(customStyleTapped), for: .touchUpInside)
        
        contentStack.addArrangedSubview(section)
    }
    
    @objc private func customStyleTapped() {
        customStyleDropdown.show()
    }
    
    // MARK: - Helpers
    
    private func createSectionView(title: String) -> UIStackView {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 12
        
        let label = UILabel()
        label.text = title
        label.font = .boldSystemFont(ofSize: 18)
        label.textColor = .label
        stack.addArrangedSubview(label)
        
        return stack
    }
    
    private func createDemoButton(title: String) -> UIButton {
        let button = UIButton(type: .system)
        button.titleLabel?.font = .systemFont(ofSize: 16, weight: .medium)
        button.backgroundColor = .systemBlue
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 8
        button.translatesAutoresizingMaskIntoConstraints = false
        button.heightAnchor.constraint(equalToConstant: 44).isActive = true
        
        // Add dropdown arrow
        let arrowImage = UIImage(systemName: "chevron.down")?.withRenderingMode(.alwaysTemplate)
        button.setImage(arrowImage, for: .normal)
        button.tintColor = .white
        button.semanticContentAttribute = .forceRightToLeft
        button.imageEdgeInsets = UIEdgeInsets(top: 0, left: 8, bottom: 0, right: 0)
        button.setTitle(title, for: .normal)
        
        return button
    }
    
    private func createResultLabel() -> UILabel {
        let label = UILabel()
        label.text = "Selected: None"
        label.font = .systemFont(ofSize: 14)
        label.textColor = .secondaryLabel
        return label
    }
    
    private func createDropdownTextField(placeholder: String, arrowColor: UIColor) -> UITextField {
        let textField = UITextField()
        textField.placeholder = placeholder
        textField.borderStyle = .roundedRect
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.heightAnchor.constraint(equalToConstant: 44).isActive = true
        
        // Left padding
        textField.leftView = UIView(frame: CGRect(x: 0, y: 0, width: 12, height: 44))
        textField.leftViewMode = .always
        
        // Dropdown arrow
        let arrowImageView = UIImageView(image: UIImage(systemName: "arrowtriangle.down.fill")?.withRenderingMode(.alwaysTemplate))
        arrowImageView.tintColor = arrowColor
        arrowImageView.frame = CGRect(x: 0, y: 0, width: 14, height: 9)
        
        let containerView = UIView(frame: CGRect(x: 0, y: 0, width: 24, height: 44))
        arrowImageView.center = CGPoint(x: 6, y: 22)
        containerView.addSubview(arrowImageView)
        containerView.isUserInteractionEnabled = true
        containerView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(arrowTapped(_:))))
        
        textField.rightView = containerView
        textField.rightViewMode = .always
        
        return textField
    }
}
