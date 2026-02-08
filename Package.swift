// swift-tools-version:5.5
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "CustomDropdownKit",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(
            name: "CustomDropdownKit",
            targets: ["CustomDropdownKit"]
        ),
    ],
    dependencies: [],
    targets: [
        .target(
            name: "CustomDropdownKit",
            dependencies: [],
            path: "Sources/CustomDropdownKit"
        ),
        .testTarget(
            name: "CustomDropdownKitTests",
            dependencies: ["CustomDropdownKit"],
            path: "Tests/CustomDropdownKitTests"
        ),
    ],
    swiftLanguageVersions: [.v5]
)
