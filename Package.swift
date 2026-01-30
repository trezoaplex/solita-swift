// swift-tools-version: 5.5.0
import PackageDescription

let package = Package(
    name: "Solita",
    platforms: [.iOS(.v11), .macOS(.v10_12)],
    products: [
        .library(
            name: "Solita",
            targets: ["Solita"]),
        .library(
            name: "BeetTrezoa",
            targets: ["BeetTrezoa"]),
        .executable(
            name: "SolitaCLI",
            targets: ["SolitaCLI"]),
    ],
    dependencies: [
        .package(name: "Beet", url: "https://github.com/trezoaplex-foundation/beet-swift.git", from: "1.0.7"),
        .package(name: "Trezoa", url: "https://github.com/trezoaplex-foundation/Trezoa.Swift.git", branch: "2.0.2"),
        .package(url: "https://github.com/kylef/PathKit.git", from: "0.9.0"),
        .package(url: "https://github.com/jakeheis/SwiftCLI", from: "6.0.0"),
    ],
    targets: [
        .executableTarget(
            name: "SolitaCLI",
            dependencies: ["Solita", "SwiftCLI", "PathKit",]),
        .target(
            name: "Solita",
            dependencies: ["Trezoa", "Beet", "PathKit", "BeetTrezoa"]),
        .target(
            name: "BeetTrezoa",
            dependencies: ["Trezoa", "Beet"]),
        .testTarget(
            name: "BeetTrezoaTests",
            dependencies: ["Solita", "Beet"],
            resources: [ .process("Resources")]),
        .testTarget(
            name: "SolitaTests",
            dependencies: ["Solita", "Beet", "PathKit", "BeetTrezoa"],
            resources: [ .process("Resources")])
    ]
)
