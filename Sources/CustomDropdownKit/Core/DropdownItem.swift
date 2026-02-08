//
//  DropdownItem.swift
//  CustomDropdownKit
//
//  Created by Navneet Kumar on 04/02/26.
//  Copyright © 2026 navneet9898. All rights reserved.
//

import Foundation

/// A model representing a single item in the dropdown list.
public struct DropdownItem: Identifiable, Hashable, Equatable {
    
    /// Unique identifier for the item
    public let id: String
    
    /// The main title displayed for this item (left column)
    public let title: String
    
    /// Optional subtitle for additional context (below title)
    public let subtitle: String?
    
    /// Optional detail text displayed on the right side (right column)
    public let detailText: String?
    
    /// Whether this item can be selected
    public let isEnabled: Bool
    
    /// Optional image name (SF Symbol or asset name)
    public let imageName: String?
    
    /// Creates a new dropdown item
    /// - Parameters:
    ///   - id: Unique identifier (defaults to UUID)
    ///   - title: The main display title (left column)
    ///   - subtitle: Optional subtitle text (below title)
    ///   - detailText: Optional detail text (right column)
    ///   - isEnabled: Whether the item is selectable (defaults to true)
    ///   - imageName: Optional image name for leading icon
    public init(
        id: String = UUID().uuidString,
        title: String,
        subtitle: String? = nil,
        detailText: String? = nil,
        isEnabled: Bool = true,
        imageName: String? = nil
    ) {
        self.id = id
        self.title = title
        self.subtitle = subtitle
        self.detailText = detailText
        self.isEnabled = isEnabled
        self.imageName = imageName
    }
    
    public func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
    
    public static func == (lhs: DropdownItem, rhs: DropdownItem) -> Bool {
        lhs.id == rhs.id
    }
}
