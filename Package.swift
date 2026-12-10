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
            .exact("15.20.0")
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
            url: "https://github.com/tradplus/TradPlusAdSDK-SPM-InMobi/releases/download/15.20.0/TPInMobiAdapter-15.20.0.xcframework.zip",
            checksum: "b1434e60320966a0638cdb34cfaa870e16e0f7e5f7886418172f6891a19f4ac0"
        ),
    ]
)
