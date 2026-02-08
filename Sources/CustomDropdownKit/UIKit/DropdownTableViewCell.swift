//
//  DropdownTableViewCell.swift
//  CustomDropdownKit
//
//  Created by Navneet Kumar on 04/02/26.
//  Copyright © 2026 navneet9898. All rights reserved.
//

import UIKit

/// Table view cell for displaying dropdown items
final class DropdownTableViewCell: UITableViewCell {
    
    // MARK: - Properties
    
    static let reuseIdentifier = "DropdownTableViewCell"
    
    private let iconImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let subtitleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let detailLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textAlignment = .right
        return label
    }()
    
    private let checkmarkImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.image = UIImage(systemName: "checkmark")
        return imageView
    }()
    
    private let labelStackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 2
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()
    
    private var iconWidthConstraint: NSLayoutConstraint?
    private var iconLeadingConstraint: NSLayoutConstraint?
    
    // MARK: - Initialization
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }
    
    // MARK: - Setup
    
    private func setupUI() {
        selectionStyle = .none
        
        contentView.addSubview(iconImageView)
        contentView.addSubview(labelStackView)
        contentView.addSubview(detailLabel)
        contentView.addSubview(checkmarkImageView)
        
        labelStackView.addArrangedSubview(titleLabel)
        labelStackView.addArrangedSubview(subtitleLabel)
        
        let iconWidth = iconImageView.widthAnchor.constraint(equalToConstant: 24)
        iconWidthConstraint = iconWidth
        
        let iconLeading = iconImageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16)
        iconLeadingConstraint = iconLeading
        
        NSLayoutConstraint.activate([
            iconLeading,
            iconImageView.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            iconWidth,
            iconImageView.heightAnchor.constraint(equalToConstant: 24),
            
            labelStackView.leadingAnchor.constraint(equalTo: iconImageView.trailingAnchor, constant: 12),
            labelStackView.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            labelStackView.trailingAnchor.constraint(lessThanOrEqualTo: detailLabel.leadingAnchor, constant: -12),
            
            detailLabel.trailingAnchor.constraint(equalTo: checkmarkImageView.leadingAnchor, constant: -8),
            detailLabel.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            
            checkmarkImageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            checkmarkImageView.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            checkmarkImageView.widthAnchor.constraint(equalToConstant: 20),
            checkmarkImageView.heightAnchor.constraint(equalToConstant: 20)
        ])
    }
    
    // MARK: - Configuration
    
    func configure(
        with item: DropdownItem,
        isSelected: Bool,
        configuration: DropdownConfiguration
    ) {
        // Title
        titleLabel.text = item.title
        titleLabel.font = configuration.titleFont
        titleLabel.textColor = item.isEnabled ? configuration.textColor : configuration.disabledTextColor
        titleLabel.textAlignment = configuration.titleTextAlignment
        
        // Subtitle
        if let subtitle = item.subtitle {
            subtitleLabel.text = subtitle
            subtitleLabel.font = configuration.subtitleFont
            subtitleLabel.textColor = item.isEnabled ? configuration.subtitleColor : configuration.disabledTextColor
            subtitleLabel.isHidden = false
        } else {
            subtitleLabel.isHidden = true
        }
        
        // Detail text (right column) - only show if enabled and has content
        if configuration.showsDetailColumn, let detailText = item.detailText {
            detailLabel.text = detailText
            detailLabel.font = configuration.detailFont
            detailLabel.textColor = item.isEnabled ? configuration.subtitleColor : configuration.disabledTextColor
            detailLabel.textAlignment = configuration.detailTextAlignment
            detailLabel.isHidden = false
        } else {
            detailLabel.isHidden = true
        }
        
        // Icon
        if let imageName = item.imageName {
            if let systemImage = UIImage(systemName: imageName) {
                iconImageView.image = systemImage
            } else {
                iconImageView.image = UIImage(named: imageName)
            }
            iconImageView.tintColor = item.isEnabled ? configuration.textColor : configuration.disabledTextColor
            iconImageView.isHidden = false
            iconWidthConstraint?.constant = 24
        } else {
            iconImageView.isHidden = true
            iconWidthConstraint?.constant = 0
        }
        
        // Checkmark
        checkmarkImageView.isHidden = !isSelected || !configuration.showsCheckmark
        checkmarkImageView.tintColor = configuration.checkmarkColor
        
        // Background
        contentView.backgroundColor = isSelected ? configuration.selectedBackgroundColor : configuration.backgroundColor
        
        // Disabled state
        isUserInteractionEnabled = item.isEnabled
        contentView.alpha = item.isEnabled ? 1.0 : 0.5
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        iconImageView.image = nil
        titleLabel.text = nil
        subtitleLabel.text = nil
        subtitleLabel.isHidden = true
        detailLabel.text = nil
        detailLabel.isHidden = true
        checkmarkImageView.isHidden = true
        contentView.alpha = 1.0
        isUserInteractionEnabled = true
    }
}
