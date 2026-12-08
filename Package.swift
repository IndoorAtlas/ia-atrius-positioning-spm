// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "IAAtriusPositioning",
    platforms: [.iOS(.v13)],
    products: [
        .library(
            name: "IAAtriusPositioning",
            targets: ["IAAtriusPositioningWrapper"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/IndoorAtlas/ios-spm.git", exact: "3.8.1"),
        .package(url: "https://github.com/Atrius-Wayfinder/wayfinder-ios-sdk.git", exact: "4.2.10"),
        .package(url: "https://github.com/maplibre/maplibre-gl-native-distribution.git", exact: "6.25.0"),
    ],
    targets: [
        .binaryTarget(
            name: "IAAtriusPositioningXCFramework",
            url: "https://dl.cloudsmith.io/public/indooratlas/ios-public-alpha/raw/names/IAAtriusPositioning/versions/2.0.0-alpha7/IAAtriusPositioning-2.0.0-alpha7-b3e9f02.zip",
            checksum: "46ec9706bba3f52c95e798d248b811e4f8a5d71ffb704ca8df6f054490441af1"
        ),
        .target(
            name: "IAAtriusPositioningWrapper",
            dependencies: [
                .target(name: "IAAtriusPositioningXCFramework"),
                .product(name: "IndoorAtlas", package: "ios-spm"),
                .product(name: "LocusLabsSDK", package: "wayfinder-ios-sdk"),
                .product(name: "MapLibre", package: "maplibre-gl-native-distribution"),
            ]
        ),
    ]
)
