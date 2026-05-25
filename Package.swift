// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "autoclicker",
    platforms: [
        .macOS(.v13)
    ],
    products: [
        .library(name: "AutoClickerCore", targets: ["AutoClickerCore"]),
        .executable(name: "AutoClicker", targets: ["AutoClickerApp"])
    ],
    targets: [
        .target(name: "AutoClickerCore"),
        .executableTarget(
            name: "AutoClickerApp",
            dependencies: ["AutoClickerCore"]
        ),
        .testTarget(
            name: "AutoClickerCoreTests",
            dependencies: ["AutoClickerCore"]
        )
    ]
)
