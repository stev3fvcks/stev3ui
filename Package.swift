// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "Stev3UI",
    platforms: [
        .iOS(.v17),
        .macOS(.v14),
    ],
    products: [
        .library(name: "Stev3UI", targets: ["Stev3UI"]),
    ],
    targets: [
        .target(name: "Stev3UI"),
        .testTarget(name: "Stev3UITests", dependencies: ["Stev3UI"]),
    ]
)
