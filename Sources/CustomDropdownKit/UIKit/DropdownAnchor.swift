//
//  DropdownAnchor.swift
//  CustomDropdownKit
//
//  Created by Navneet Kumar on 04/02/26.
//  Copyright © 2026 navneet9898. All rights reserved.
//

import UIKit

/// Protocol for views that can anchor a dropdown
public protocol DropdownAnchor: AnyObject {
    
    /// The view to anchor the dropdown to
    var anchorView: UIView { get }
    
    /// Called when the selection changes
    /// - Parameter items: The currently selected items
    func didUpdateSelection(_ items: [DropdownItem])
}

// MARK: - Default Implementation

public extension DropdownAnchor {
    func didUpdateSelection(_ items: [DropdownItem]) {
        // Default empty implementation
    }
}

// MARK: - UIView Conformance

extension UIView: DropdownAnchor {
    public var anchorView: UIView { self }
}

// MARK: - Convenience Anchor Wrapper

/// A wrapper class for using any UIView as a dropdown anchor with custom selection handling
public final class DropdownAnchorWrapper: DropdownAnchor {
    
    public let anchorView: UIView
    private let selectionHandler: (([DropdownItem]) -> Void)?
    
    /// Creates a wrapper for the given view
    /// - Parameters:
    ///   - view: The view to anchor to
    ///   - onSelectionChange: Handler called when selection changes
    public init(view: UIView, onSelectionChange: (([DropdownItem]) -> Void)? = nil) {
        self.anchorView = view
        self.selectionHandler = onSelectionChange
    }
    
    public func didUpdateSelection(_ items: [DropdownItem]) {
        selectionHandler?(items)
    }
}
