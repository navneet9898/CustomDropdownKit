//
//  ContentView.swift
//  CustomDropdownDemo
//
//  Created by Navneet Kumar on 04/02/26.
//  Copyright © 2026 navneet9898. All rights reserved.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            SwiftUIDemoView()
                .tabItem {
                    Label("SwiftUI", systemImage: "swift")
                }
            
            UIKitDemoViewControllerRepresentable()
                .tabItem {
                    Label("UIKit", systemImage: "uiwindow.split.2x1")
                }
        }
    }
}

// MARK: - UIKit View Controller Wrapper

struct UIKitDemoViewControllerRepresentable: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> UINavigationController {
        let viewController = UIKitDemoViewController()
        let navigationController = UINavigationController(rootViewController: viewController)
        return navigationController
    }
    
    func updateUIViewController(_ uiViewController: UINavigationController, context: Context) {}
}

#Preview {
    ContentView()
}
