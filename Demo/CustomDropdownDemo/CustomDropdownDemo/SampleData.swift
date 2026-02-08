//
//  SampleData.swift
//  CustomDropdownDemo
//
//  Created by Navneet Kumar on 04/02/26.
//  Copyright © 2026 navneet9898. All rights reserved.
//

import Foundation
import CustomDropdownKit

enum SampleData {
    
    static let fruits = [
        DropdownItem(title: "Apple", imageName: "apple.logo"),
        DropdownItem(title: "Banana", imageName: "leaf"),
        DropdownItem(title: "Cherry", imageName: "heart.fill"),
        DropdownItem(title: "Date", imageName: "calendar"),
        DropdownItem(title: "Elderberry", imageName: "star"),
    ]
    
    static let countries = [
        DropdownItem(id: "us", title: "United States", subtitle: "North America"),
        DropdownItem(id: "ca", title: "Canada", subtitle: "North America"),
        DropdownItem(id: "uk", title: "United Kingdom", subtitle: "Europe"),
        DropdownItem(id: "de", title: "Germany", subtitle: "Europe"),
        DropdownItem(id: "jp", title: "Japan", subtitle: "Asia"),
        DropdownItem(id: "au", title: "Australia", subtitle: "Oceania"),
    ]
    
    static let feedings = [
        DropdownItem(title: "Feeding 1", detailText: "6000 lbs"),
        DropdownItem(title: "Feeding 2", detailText: "7000 lbs"),
        DropdownItem(title: "Feeding 3", detailText: "5500 lbs"),
        DropdownItem(title: "Feeding 4", detailText: "8000 lbs"),
        DropdownItem(title: "Feeding 5", detailText: "6500 lbs"),
    ]
    
    static let colors = [
        DropdownItem(title: "Red", imageName: "circle.fill"),
        DropdownItem(title: "Green", imageName: "circle.fill"),
        DropdownItem(title: "Blue", imageName: "circle.fill"),
        DropdownItem(title: "Yellow", imageName: "circle.fill"),
        DropdownItem(title: "Purple", imageName: "circle.fill"),
        DropdownItem(title: "Orange", imageName: "circle.fill"),
        DropdownItem(title: "Disabled", isEnabled: false, imageName: "xmark.circle"),
    ]
}
