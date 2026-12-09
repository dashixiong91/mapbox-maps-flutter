// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "mapbox_maps_flutter",
    platforms: [.iOS(.v12)],
    products: [
        .library(name: "mapbox-maps-flutter", targets: ["mapbox_maps_flutter"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework"),
        .package(url: "https://github.com/mapbox/mapbox-maps-ios.git", .upToNextMinor(from: "11.5.1")),
        .package(url: "https://github.com/mapbox/turf-swift.git", exact: "2.8.0"),
        .package(url: "https://github.com/mapbox/mapbox-common-ios.git", .upToNextMinor(from: "24.5.0")),
        .package(url: "https://github.com/mapbox/mapbox-core-maps-ios.git", .upToNextMinor(from: "11.5.1"))
    ],
    targets: [
        .target(
            name: "mapbox_maps_flutter",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                .product(name: "MapboxMaps", package: "mapbox-maps-ios"),
                .product(name: "Turf", package: "turf-swift"),
                .product(name: "MapboxCommon", package: "mapbox-common-ios"),
                .product(name: "MapboxCoreMaps", package: "mapbox-core-maps-ios")
            ],
            exclude: ["mapbox_maps_flutter.h"]
        )
    ]
)
