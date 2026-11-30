// swift-tools-version: 6.2

import PackageDescription

let package = Package(
    name: "BIASystemKit",
    platforms: [
        .iOS(.v15),
        .tvOS(.v15),
        .watchOS(.v9),
        .visionOS(.v1)
    ],
    products: [
        .library(name: "BIASystemKit", targets: ["BIASystemKit"])
    ],
    targets: [
        .target(name: "BIASystemKit"),
        .testTarget(name: "BIASystemKitTests", dependencies: ["BIASystemKit"])
    ],
    swiftLanguageModes: [.v6]
)
