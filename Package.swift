// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "IconsaxSwiftUI",
    platforms: [
        .iOS(.v16),
        .macOS(.v13),
        .tvOS(.v16),
        .watchOS(.v9),
        .visionOS(.v1)
    ],
    products: [
        .library(
            name: "IconsaxSwiftUI",
            targets: ["IconsaxSwiftUI"]
        )
    ],
    targets: [
        .target(
            name: "IconsaxSwiftUI",
            resources: [
                .process("Resources")
            ]
        ),
        .testTarget(
            name: "IconsaxSwiftUITests",
            dependencies: ["IconsaxSwiftUI"]
        )
    ]
)
