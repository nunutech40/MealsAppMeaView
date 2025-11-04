// swift-tools-version: 6.0
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "MealView",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "MealView",
            targets: ["MealView"]),
    ],
    dependencies: [
        // Opsi A: ambil dari remote repo (ganti URL & versi sesuai repo-mu)
        .package(url: "https://github.com/nunutech40/MealsAppCore.git", from: "1.0.1"),
        .package(url: "https://github.com/nunutech40/MealsAppCommon", from: "1.0.0"),
        .package(url: "https://github.com/nunutech40/MealsAppMeal", from: "1.0.0"),
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "MealView",
            dependencies: [
                .product(name: "Core", package: "MealsAppCore"),
                .product(name: "Common", package: "MealsAppCommon"),
                .product(name: "Meal", package: "MealsAppMeal"),
            ]
        ),

    ]
)
