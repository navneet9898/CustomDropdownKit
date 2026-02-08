//
//  SelectionMode.swift
//  CustomDropdownKit
//
//  Created by Navneet Kumar on 04/02/26.
//  Copyright © 2026 navneet9898. All rights reserved.
//

import Foundation

/// Defines the selection behavior of the dropdown
public enum SelectionMode: Equatable {
    
    /// Only one item can be selected at a time
    case single
    
    /// Multiple items can be selected
    /// - Parameter max: Optional maximum number of selections allowed (nil = unlimited)
    case multiple(max: Int? = nil)
    
    /// Returns true if this is a multiple selection mode
    public var isMultiple: Bool {
        switch self {
        case .single:
            return false
        case .multiple:
            return true
        }
    }
    
    /// Returns the maximum allowed selections for multiple mode, nil for single mode
    public var maxSelections: Int? {
        switch self {
        case .single:
            return 1
        case .multiple(let max):
            return max
        }
    }
}
