// swift-tools-version:5.3

import PackageDescription

let package = Package(
    name: "TradPlusInMobiAdapter",
    platforms: [
        .iOS(.v12),
    ],
    products: [
        .library(
            name: "TradPlusInMobiAdapter",
            targets: ["TradPlusInMobiAdapter"]
        ),
    ],
    dependencies: [
        .package(
            url: "https://github.com/tradplus/TradPlusAdSDK-SPM.git",
            .exact("15.20.1")
        ),
        .package(
            url: "https://github.com/InMobi/InMobiSDK-Swift-Package.git",
            .exact("11.5.0")
        ),
    ],
    targets: [
        .target(
            name: "TradPlusInMobiAdapter",
            dependencies: [
                .target(name: "TPInMobiAdapter"),
                .product(name: "TradPlusAdSDK", package: "TradPlusAdSDK-SPM"),
                .product(name: "InMobiSDK", package: "InMobiSDK-Swift-Package"),
            ],
            path: ".",
            sources: ["Sources/TradPlusInMobiAdapter/TradPlusInMobiAdapter.swift"]
        ),
        .binaryTarget(
            name: "TPInMobiAdapter",
            url: "https://github.com/tradplus/TradPlusAdSDK-SPM-InMobi/releases/download/15.20.1/TPInMobiAdapter-15.20.1.xcframework.zip",
            checksum: "b618cc8a24a9ec68feebd85124ef64dba68dd45821bf7bbc0e497dd63c568c07"
        ),
    ]
)
