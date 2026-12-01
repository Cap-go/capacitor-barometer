// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorBarometer",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapgoCapacitorBarometer",
            targets: ["CapacitorBarometerPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "CapacitorBarometerPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/CapacitorBarometerPlugin"),
        .testTarget(
            name: "CapacitorBarometerPluginTests",
            dependencies: ["CapacitorBarometerPlugin"],
            path: "ios/Tests/CapacitorBarometerPluginTests")
    ]
)
