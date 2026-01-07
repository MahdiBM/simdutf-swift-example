// swift-tools-version: 6.3
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "SIMDUTF_Swift_Example",
    platforms: [
        .macOS(.v26),
        .iOS(.v26),
        .tvOS(.v26),
        .watchOS(.v26),
        .visionOS(.v26),
    ],
    dependencies: [
        .package(url: "https://github.com/MahdiBM/simdutf.git", branch: "mmbm-swift-take-2")
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .executableTarget(
            name: "SIMDUTF_Swift_Example",
            dependencies: [
                .product(name: "simdutf", package: "simdutf")
            ],
            swiftSettings: settings,
        ),
        .testTarget(
            name: "SIMDUTF_Swift_Example_Tests",
            dependencies: [
                .product(name: "simdutf", package: "simdutf")
            ],
            swiftSettings: settings,
        ),
    ],
    swiftLanguageModes: [.v6],
    cxxLanguageStandard: .cxx20,
)

var settings: [SwiftSetting] {
    [
        .interoperabilityMode(.Cxx),
        .enableExperimentalFeature("SafeInteropWrappers"),
    ]
}
