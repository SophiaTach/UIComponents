// swift-tools-version: 6.1
// The swift-tools-version declares the minimum version of Swift required to build this package.

// swift-tools-version: 5.7
// swift-tools-version: 5.7
import PackageDescription

let package = Package(
    name: "UIComponents",
    platforms: [
        .iOS(.v16)  // ← ЯВНО УКАЗЫВАЕМ ВЕРСИЮ iOS
    ],
    products: [
        .library(
            name: "UIComponents",
            targets: ["UIComponents"]),
    ],
    dependencies: [
        // Пока зависимостей нет
    ],
    targets: [
        .target(
            name: "UIComponents",
            dependencies: [],
            // Можно добавить настройки компиляции
            swiftSettings: [
                .enableExperimentalFeature("StrictConcurrency")
            ]
        ),
        .testTarget(
            name: "UIComponentsTests",
            dependencies: ["UIComponents"]),
    ]
)
