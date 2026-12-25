// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "bipm-international-system-of-units",
    platforms: [.macOS(.v27), .iOS(.v27), .tvOS(.v27), .watchOS(.v27), .visionOS(.v27)],
    products: [.library(name: "BIPM International System of Units", targets: ["BIPM International System of Units"])],
    dependencies: [
        .package(url: "https://github.com/rule-codes/bipm-publications", branch: "main"),
        .package(url: "https://github.com/rule-codes/rational", branch: "main"),
        .package(url: "https://github.com/rule-codes/radical", branch: "main"),
    ],
    targets: [
        .target(
            name: "BIPM International System of Units",
            dependencies: [
                .product(name: "BIPM", package: "bipm-publications"),
                .product(name: "Radical", package: "radical"),
                .product(name: "Rational", package: "rational"),
            ]
        ),
        .testTarget(
            name: "BIPM International System of Units Tests",
            dependencies: [
                .target(name: "BIPM International System of Units"),
                .product(name: "Radical", package: "radical"),
                .product(name: "Rational", package: "rational"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
