//
//  DropdownViewModifier.swift
//  CustomDropdownKit
//
//  Created by Navneet Kumar on 04/02/26.
//  Copyright © 2026 navneet9898. All rights reserved.
//

import SwiftUI

// MARK: - DropdownViewModifier

@available(iOS 13.0, *)
struct DropdownViewModifier: ViewModifier {
    
    @Binding var isPresented: Bool
    let items: [DropdownItem]
    let configuration: DropdownConfiguration
    let onSelection: ([DropdownItem]) -> Void
    
    @State private var selectedItems: [DropdownItem] = []
    
    func body(content: Content) -> some View {
        content
            .background(
                DropdownPresenter(
                    isPresented: $isPresented,
                    items: items,
                    selectedItems: $selectedItems,
                    configuration: configuration,
                    onSelection: onSelection
                )
            )
    }
}

// MARK: - DropdownPresenter

@available(iOS 13.0, *)
struct DropdownPresenter: UIViewRepresentable {
    
    @Binding var isPresented: Bool
    let items: [DropdownItem]
    @Binding var selectedItems: [DropdownItem]
    let configuration: DropdownConfiguration
    let onSelection: ([DropdownItem]) -> Void
    
    func makeUIView(context: Context) -> UIView {
        let view = UIView()
        view.backgroundColor = .clear
        return view
    }
    
    func updateUIView(_ uiView: UIView, context: Context) {
        if isPresented && !context.coordinator.dropdown.isVisible {
            context.coordinator.dropdown.items = items
            context.coordinator.dropdown.configuration = configuration
            context.coordinator.dropdown.anchor(to: uiView)
            
            DispatchQueue.main.async {
                context.coordinator.dropdown.show()
            }
        } else if !isPresented && context.coordinator.dropdown.isVisible {
            context.coordinator.dropdown.dismiss()
        }
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    class Coordinator {
        let dropdown: Dropdown
        var parent: DropdownPresenter
        
        init(_ parent: DropdownPresenter) {
            self.parent = parent
            self.dropdown = Dropdown(configuration: parent.configuration)
            
            dropdown.selectionChanged = { [weak self] items in
                self?.parent.selectedItems = items
                self?.parent.onSelection(items)
            }
            
            dropdown.didHide = { [weak self] in
                self?.parent.isPresented = false
            }
        }
    }
}

// MARK: - View Extension

@available(iOS 13.0, *)
public extension View {
    
    /// Attaches a dropdown to the view
    /// - Parameters:
    ///   - isPresented: Binding to control dropdown visibility
    ///   - items: The items to display
    ///   - configuration: Configuration for appearance and behavior
    ///   - onSelection: Callback when selection changes
    func dropdown(
        isPresented: Binding<Bool>,
        items: [DropdownItem],
        configuration: DropdownConfiguration = .default,
        onSelection: @escaping ([DropdownItem]) -> Void
    ) -> some View {
        modifier(
            DropdownViewModifier(
                isPresented: isPresented,
                items: items,
                configuration: configuration,
                onSelection: onSelection
            )
        )
    }
}

// MARK: - DropdownButton (SwiftUI Native)

@available(iOS 13.0, *)
public struct DropdownButton<Label: View>: View {
    
    @Binding var selectedItems: [DropdownItem]
    let items: [DropdownItem]
    let configuration: DropdownConfiguration
    let label: () -> Label
    
    @State private var isPresented = false
    
    public init(
        selectedItems: Binding<[DropdownItem]>,
        items: [DropdownItem],
        configuration: DropdownConfiguration = .default,
        @ViewBuilder label: @escaping () -> Label
    ) {
        self._selectedItems = selectedItems
        self.items = items
        self.configuration = configuration
        self.label = label
    }
    
    public var body: some View {
        Button(action: {
            isPresented.toggle()
        }) {
            label()
        }
        .dropdown(
            isPresented: $isPresented,
            items: items,
            configuration: configuration
        ) { selected in
            selectedItems = selected
        }
    }
}

// MARK: - DropdownPicker (SwiftUI Native)

@available(iOS 14.0, *)
public struct DropdownPicker: View {
    
    let title: String
    @Binding var selectedItems: [DropdownItem]
    let items: [DropdownItem]
    let configuration: DropdownConfiguration
    
    @State private var isPresented = false
    
    public init(
        _ title: String,
        selectedItems: Binding<[DropdownItem]>,
        items: [DropdownItem],
        configuration: DropdownConfiguration = .default
    ) {
        self.title = title
        self._selectedItems = selectedItems
        self.items = items
        self.configuration = configuration
    }
    
    public var body: some View {
        Button(action: {
            isPresented.toggle()
        }) {
            HStack {
                Text(displayText)
                    .foregroundColor(selectedItems.isEmpty ? .secondary : .primary)
                Spacer()
                Image(systemName: "chevron.down")
                    .foregroundColor(.secondary)
                    .rotationEffect(.degrees(isPresented ? 180 : 0))
                    .animation(.easeInOut(duration: 0.2), value: isPresented)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 10)
            .background(Color(.systemGray6))
            .cornerRadius(8)
        }
        .buttonStyle(PlainButtonStyle())
        .dropdown(
            isPresented: $isPresented,
            items: items,
            configuration: configuration
        ) { selected in
            selectedItems = selected
        }
    }
    
    private var displayText: String {
        if selectedItems.isEmpty {
            return title
        } else if selectedItems.count == 1 {
            return selectedItems.first?.title ?? title
        } else {
            return "\(selectedItems.count) selected"
        }
    }
}
