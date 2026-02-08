//
//  DropdownConfiguration.swift
//  CustomDropdownKit
//
//  Created by Navneet Kumar on 04/02/26.
//  Copyright © 2026 navneet9898. All rights reserved.
//

import UIKit

/// Configuration options for customizing dropdown appearance and behavior
public struct DropdownConfiguration {
    
    // MARK: - Selection
    
    /// The selection mode (single or multiple)
    public var selectionMode: SelectionMode
    
    /// Whether to dismiss the dropdown after selection (only applicable for single selection)
    public var dismissOnSelection: Bool
    
    // MARK: - Layout
    
    /// Height of each row in the dropdown
    public var rowHeight: CGFloat
    
    /// Maximum height of the dropdown (nil = no limit)
    public var maxHeight: CGFloat?
    
    /// Corner radius of the dropdown container
    public var cornerRadius: CGFloat
    
    /// Padding from the anchor view
    public var anchorOffset: CGFloat
    
    /// Width of the dropdown (nil = match anchor width)
    public var width: CGFloat?
    
    // MARK: - Appearance
    
    /// Background color of the dropdown
    public var backgroundColor: UIColor
    
    /// Text color for item titles
    public var textColor: UIColor
    
    /// Text color for item subtitles
    public var subtitleColor: UIColor
    
    /// Text color for disabled items
    public var disabledTextColor: UIColor
    
    /// Background color for selected items
    public var selectedBackgroundColor: UIColor
    
    /// Separator color between items
    public var separatorColor: UIColor
    
    /// Whether to show separators between items
    public var showsSeparators: Bool
    
    /// Whether to show checkmark for selected items
    public var showsCheckmark: Bool
    
    /// Checkmark tint color
    public var checkmarkColor: UIColor
    
    // MARK: - Font
    
    /// Font for item titles
    public var titleFont: UIFont
    
    /// Font for item subtitles
    public var subtitleFont: UIFont
    
    /// Font for detail text (right column)
    public var detailFont: UIFont
    
    // MARK: - Column Layout
    
    /// Whether to show the detail column (two-column layout)
    public var showsDetailColumn: Bool
    
    /// Alignment for title text (left column)
    public var titleTextAlignment: NSTextAlignment
    
    /// Alignment for detail text (right column)
    public var detailTextAlignment: NSTextAlignment
    
    // MARK: - Shadow
    
    /// Whether to show shadow
    public var showsShadow: Bool
    
    /// Shadow color
    public var shadowColor: UIColor
    
    /// Shadow opacity
    public var shadowOpacity: Float
    
    /// Shadow radius
    public var shadowRadius: CGFloat
    
    /// Shadow offset
    public var shadowOffset: CGSize
    
    // MARK: - Animation
    
    /// Animation duration for show/hide
    public var animationDuration: TimeInterval
    
    /// Whether to animate dropdown appearance
    public var animatesPresentation: Bool
    
    // MARK: - Behavior
    
    /// Whether tapping outside dismisses the dropdown
    public var dismissOnTapOutside: Bool
    
    /// Whether the dropdown adjusts position to avoid keyboard
    public var keyboardAware: Bool
    
    /// Preferred direction for dropdown to appear
    public var preferredDirection: DropdownDirection
    
    // MARK: - Initializer
    
    /// Creates a configuration with default values
    public init(
        selectionMode: SelectionMode = .single,
        dismissOnSelection: Bool = true,
        rowHeight: CGFloat = 44,
        maxHeight: CGFloat? = 300,
        cornerRadius: CGFloat = 8,
        anchorOffset: CGFloat = 4,
        width: CGFloat? = nil,
        backgroundColor: UIColor = .systemBackground,
        textColor: UIColor = .label,
        subtitleColor: UIColor = .secondaryLabel,
        disabledTextColor: UIColor = .tertiaryLabel,
        selectedBackgroundColor: UIColor = .systemGray5,
        separatorColor: UIColor = .separator,
        showsSeparators: Bool = true,
        showsCheckmark: Bool = true,
        checkmarkColor: UIColor = .systemBlue,
        titleFont: UIFont = .systemFont(ofSize: 16),
        subtitleFont: UIFont = .systemFont(ofSize: 12),
        detailFont: UIFont = .systemFont(ofSize: 16),
        showsDetailColumn: Bool = true,
        titleTextAlignment: NSTextAlignment = .left,
        detailTextAlignment: NSTextAlignment = .right,
        showsShadow: Bool = true,
        shadowColor: UIColor = .black,
        shadowOpacity: Float = 0.15,
        shadowRadius: CGFloat = 8,
        shadowOffset: CGSize = CGSize(width: 0, height: 4),
        animationDuration: TimeInterval = 0.25,
        animatesPresentation: Bool = true,
        dismissOnTapOutside: Bool = true,
        keyboardAware: Bool = true,
        preferredDirection: DropdownDirection = .bottom
    ) {
        self.selectionMode = selectionMode
        self.dismissOnSelection = dismissOnSelection
        self.rowHeight = rowHeight
        self.maxHeight = maxHeight
        self.cornerRadius = cornerRadius
        self.anchorOffset = anchorOffset
        self.width = width
        self.backgroundColor = backgroundColor
        self.textColor = textColor
        self.subtitleColor = subtitleColor
        self.disabledTextColor = disabledTextColor
        self.selectedBackgroundColor = selectedBackgroundColor
        self.separatorColor = separatorColor
        self.showsSeparators = showsSeparators
        self.showsCheckmark = showsCheckmark
        self.checkmarkColor = checkmarkColor
        self.titleFont = titleFont
        self.subtitleFont = subtitleFont
        self.detailFont = detailFont
        self.showsDetailColumn = showsDetailColumn
        self.titleTextAlignment = titleTextAlignment
        self.detailTextAlignment = detailTextAlignment
        self.showsShadow = showsShadow
        self.shadowColor = shadowColor
        self.shadowOpacity = shadowOpacity
        self.shadowRadius = shadowRadius
        self.shadowOffset = shadowOffset
        self.animationDuration = animationDuration
        self.animatesPresentation = animatesPresentation
        self.dismissOnTapOutside = dismissOnTapOutside
        self.keyboardAware = keyboardAware
        self.preferredDirection = preferredDirection
    }
    
    /// Default configuration
    public static let `default` = DropdownConfiguration()
}

// MARK: - DropdownDirection

/// Direction for dropdown to appear relative to anchor
public enum DropdownDirection {
    case top
    case bottom
    case automatic
}
