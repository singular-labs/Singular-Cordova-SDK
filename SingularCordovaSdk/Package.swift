// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "singular_cordova_sdk",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "singular_cordova_sdk", targets: ["SingularCordovaSdk"])
    ],
    dependencies: [
        .package(url: "https://github.com/apache/cordova-ios.git", branch: "master"),
        .package(url: "https://github.com/singular-labs/Singular-iOS-SDK.git", exact: "12.17.0")
    ],
    targets: [
        .target(
            name: "SingularCordovaSdk",
            dependencies: [
                .product(name: "Cordova", package: "cordova-ios"),
                .product(name: "Singular", package: "Singular-iOS-SDK")
            ],
            path: "src/ios",
            publicHeadersPath: "."
        )
    ]
)
