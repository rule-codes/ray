// swift-tools-version: 6.4
import PackageDescription

let package = Package(
    name: "ray",
    platforms: [.macOS(.v27), .iOS(.v27), .tvOS(.v27), .watchOS(.v27), .visionOS(.v27)],
    products: [.library(name: "Ray", targets: ["Ray"]), .library(name: "Ray Test Support", targets: ["Ray Test Support"])],
    dependencies: [
        .package(url: "https://github.com/rule-codes/line", branch: "main"),
        .package(url: "https://github.com/rule-codes/magnitude", branch: "main"),
        .package(url: "https://github.com/rule-codes/point", branch: "main"),
        .package(url: "https://github.com/rule-codes/tagged", branch: "main"),
    ],
    targets: [
        .target(
            name: "Ray",
            dependencies: [
                .product(name: "Line", package: "line"),
                .product(name: "Magnitude", package: "magnitude"),
            ]
        ),
        .target(
            name: "Ray Test Support",
            dependencies: [.target(name: "Ray")],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "Ray Tests",
            dependencies: [
                .target(name: "Ray Test Support"),
                .target(name: "Ray"),
                .product(name: "Point", package: "point"),
                .product(name: "Tagged", package: "tagged"),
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
