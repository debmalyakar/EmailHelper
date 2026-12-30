// swift-tools-version: 6.3
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "ComposeEmailFeature",
    platforms : [
        .iOS(.v17)
    ],
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "ComposeEmailFeature",
            targets: ["ComposeEmailFeature"]
        ),
    ],
    dependencies: [
        .package(path: "../../NavigationKit"),
        .package(path: "../../DesignSystem"),
        .package(path: "../../Common"),
        .package(path: "../../AIKit"),
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "ComposeEmailFeature",
            dependencies: ["NavigationKit", "DesignSystem" , "Common" , "AIKit"]
        ),
        .testTarget(
            name: "ComposeEmailFeatureTests",
            dependencies: ["ComposeEmailFeature"]
        ),
    ],
    swiftLanguageModes: [.v6]
)
