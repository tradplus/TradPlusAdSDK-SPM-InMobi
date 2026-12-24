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
            .upToNextMinor(from: "15.21.0")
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
            url: "https://github.com/tradplus/TradPlusAdSDK-SPM-InMobi/releases/download/15.21.0/TPInMobiAdapter-15.21.0.xcframework.zip",
            checksum: "29110210aa756ddcc6eb2149946a9969d7d62a596c4e2997e027b507b718dfbc"
        ),
    ]
)
