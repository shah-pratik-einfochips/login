// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "LoginKit",
    platforms: [
        .iOS(.v16)
    ],
    products: [
        .library(
            name: "LoginKit",
            targets: ["LoginKit"]
        ),
    ],
    targets: [
        .target(
            name: "LoginKit",
            path: "Sources/LoginKit"
        ),
    ]
)
