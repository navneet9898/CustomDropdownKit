//
//  CustomDropdownKitTests.swift
//  CustomDropdownKit
//
//  Created by Navneet Kumar on 04/02/26.
//  Copyright © 2026 navneet9898. All rights reserved.
//

import XCTest
@testable import CustomDropdownKit

final class CustomDropdownKitTests: XCTestCase {
    
    // MARK: - DropdownItem Tests
    
    func testDropdownItemInitialization() {
        let item = DropdownItem(
            id: "test-id",
            title: "Test Title",
            subtitle: "Test Subtitle",
            isEnabled: true,
            imageName: "star"
        )
        
        XCTAssertEqual(item.id, "test-id")
        XCTAssertEqual(item.title, "Test Title")
        XCTAssertEqual(item.subtitle, "Test Subtitle")
        XCTAssertTrue(item.isEnabled)
        XCTAssertEqual(item.imageName, "star")
    }
    
    func testDropdownItemDefaults() {
        let item = DropdownItem(title: "Simple Item")
        
        XCTAssertFalse(item.id.isEmpty)
        XCTAssertEqual(item.title, "Simple Item")
        XCTAssertNil(item.subtitle)
        XCTAssertTrue(item.isEnabled)
        XCTAssertNil(item.imageName)
    }
    
    func testDropdownItemEquality() {
        let item1 = DropdownItem(id: "same-id", title: "Item 1")
        let item2 = DropdownItem(id: "same-id", title: "Item 2")
        let item3 = DropdownItem(id: "different-id", title: "Item 1")
        
        XCTAssertEqual(item1, item2) // Same ID
        XCTAssertNotEqual(item1, item3) // Different ID
    }
    
    func testDropdownItemHashable() {
        let item1 = DropdownItem(id: "id-1", title: "Item 1")
        let item2 = DropdownItem(id: "id-2", title: "Item 2")
        
        var set = Set<DropdownItem>()
        set.insert(item1)
        set.insert(item2)
        set.insert(item1) // Duplicate
        
        XCTAssertEqual(set.count, 2)
    }
    
    // MARK: - SelectionMode Tests
    
    func testSelectionModeSingle() {
        let mode = SelectionMode.single
        
        XCTAssertFalse(mode.isMultiple)
        XCTAssertEqual(mode.maxSelections, 1)
    }
    
    func testSelectionModeMultipleUnlimited() {
        let mode = SelectionMode.multiple(max: nil)
        
        XCTAssertTrue(mode.isMultiple)
        XCTAssertNil(mode.maxSelections)
    }
    
    func testSelectionModeMultipleLimited() {
        let mode = SelectionMode.multiple(max: 5)
        
        XCTAssertTrue(mode.isMultiple)
        XCTAssertEqual(mode.maxSelections, 5)
    }
    
    // MARK: - DropdownConfiguration Tests
    
    func testConfigurationDefaults() {
        let config = DropdownConfiguration.default
        
        XCTAssertEqual(config.rowHeight, 44)
        XCTAssertEqual(config.cornerRadius, 8)
        XCTAssertTrue(config.dismissOnSelection)
        XCTAssertTrue(config.showsCheckmark)
        XCTAssertTrue(config.dismissOnTapOutside)
        XCTAssertTrue(config.keyboardAware)
    }
    
    func testConfigurationCustomization() {
        var config = DropdownConfiguration()
        config.selectionMode = .multiple(max: 3)
        config.rowHeight = 60
        config.cornerRadius = 12
        config.showsCheckmark = false
        
        XCTAssertTrue(config.selectionMode.isMultiple)
        XCTAssertEqual(config.rowHeight, 60)
        XCTAssertEqual(config.cornerRadius, 12)
        XCTAssertFalse(config.showsCheckmark)
    }
    
    // MARK: - Dropdown Tests
    
    func testDropdownInitialization() {
        let dropdown = Dropdown()
        
        XCTAssertTrue(dropdown.items.isEmpty)
        XCTAssertTrue(dropdown.selectedItems.isEmpty)
        XCTAssertFalse(dropdown.isVisible)
    }
    
    func testDropdownItemsAssignment() {
        let dropdown = Dropdown()
        let items = [
            DropdownItem(title: "Item 1"),
            DropdownItem(title: "Item 2"),
            DropdownItem(title: "Item 3")
        ]
        
        dropdown.items = items
        
        XCTAssertEqual(dropdown.items.count, 3)
    }
    
    func testDropdownClearSelection() {
        let dropdown = Dropdown()
        dropdown.items = [DropdownItem(title: "Item")]
        
        // Simulate selection
        dropdown.select(item: dropdown.items[0])
        XCTAssertEqual(dropdown.selectedItems.count, 1)
        
        dropdown.clearSelection()
        XCTAssertTrue(dropdown.selectedItems.isEmpty)
    }
    
    // MARK: - Version Test
    
    func testVersion() {
        XCTAssertEqual(CustomDropdownKit.version, "1.0.0")
    }
}
