//
//  SwiftUIDemoView.swift
//  CustomDropdownDemo
//
//  Created by Navneet Kumar on 04/02/26.
//  Copyright © 2026 navneet9898. All rights reserved.
//

import SwiftUI
import CustomDropdownKit

struct SwiftUIDemoView: View {
    
    // MARK: - State
    
    @State private var showBasicDropdown = false
    @State private var basicSelection: [DropdownItem] = []
    
    @State private var showMultiDropdown = false
    @State private var multiSelection: [DropdownItem] = []
    
    @State private var pickerSelection: [DropdownItem] = []
    
    @State private var customButtonSelection: [DropdownItem] = []
    
    private var multiSelectConfig: DropdownConfiguration {
        var config = DropdownConfiguration()
        config.selectionMode = .multiple(max: 3)
        config.dismissOnSelection = false
        return config
    }
    
    // MARK: - Body
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 32) {
                    basicDropdownSection
                    multiSelectSection
                    pickerSection
                    customButtonSection
                }
                .padding()
            }
            .navigationTitle("SwiftUI Demo")
        }
    }
    
    // MARK: - Sections
    
    private var basicDropdownSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Basic Dropdown")
                .font(.headline)
            
            DropdownTriggerButton(
                title: basicSelection.first?.title ?? "Select a Fruit",
                isExpanded: showBasicDropdown,
                color: .blue
            ) {
                showBasicDropdown.toggle()
            }
            .dropdown(
                isPresented: $showBasicDropdown,
                items: SampleData.fruits
            ) { selected in
                basicSelection = selected
            }
            
            Text("Selected: \(basicSelection.first?.title ?? "None")")
                .font(.caption)
                .foregroundColor(.secondary)
        }
    }
    
    private var multiSelectSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Multi-Selection (Max 3)")
                .font(.headline)
            
            DropdownTriggerButton(
                title: multiSelection.isEmpty ? "Select Countries" : "\(multiSelection.count) selected",
                isExpanded: showMultiDropdown,
                color: .green
            ) {
                showMultiDropdown.toggle()
            }
            .dropdown(
                isPresented: $showMultiDropdown,
                items: SampleData.countries,
                configuration: multiSelectConfig
            ) { selected in
                multiSelection = selected
            }
            
            Text("Selected: \(multiSelection.map { $0.title }.joined(separator: ", "))")
                .font(.caption)
                .foregroundColor(.secondary)
                .lineLimit(2)
        }
    }
    
    private var pickerSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("DropdownPicker")
                .font(.headline)
            
            DropdownPicker(
                "Select a Fruit",
                selectedItems: $pickerSelection,
                items: SampleData.fruits
            )
            
            Text("Selected: \(pickerSelection.first?.title ?? "None")")
                .font(.caption)
                .foregroundColor(.secondary)
        }
    }
    
    private var customButtonSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("DropdownButton")
                .font(.headline)
            
            DropdownButton(
                selectedItems: $customButtonSelection,
                items: SampleData.countries
            ) {
                HStack {
                    Image(systemName: "globe")
                        .padding(.leading, 4)
                    Text(customButtonSelection.first?.title ?? "Choose Country")
                    Spacer()
                    Image(systemName: "arrowtriangle.down.fill")
                        .resizable()
                        .frame(width: 12, height: 8)
                        .padding(.trailing, 12)
                }
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.orange, lineWidth: 2)
                )
                .foregroundColor(.orange)
            }
            
            Text("Selected: \(customButtonSelection.first?.title ?? "None")")
                .font(.caption)
                .foregroundColor(.secondary)
        }
    }
}

// MARK: - Reusable Dropdown Trigger Button

struct DropdownTriggerButton: View {
    let title: String
    let isExpanded: Bool
    let color: Color
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack {
                Text(title)
                    .padding(.leading, 4)
                Spacer()
                Image(systemName: "arrowtriangle.down.fill")
                    .resizable()
                    .frame(width: 12, height: 8)
                    .rotationEffect(.degrees(isExpanded ? 180 : 0))
                    .padding(.trailing, 12)
            }
            .padding()
            .background(color)
            .foregroundColor(.white)
            .cornerRadius(8)
        }
    }
}

#Preview {
    SwiftUIDemoView()
}
