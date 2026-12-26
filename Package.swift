// swift-tools-version: 6.0
import PackageDescription

// The app is TicTacToe.xcodeproj. This package holds only its rules, so `swift test` runs without a simulator.
let package = Package(
    name: "TicTacToe",
    platforms: [.iOS(.v17), .macOS(.v14)],
    targets: [
        .target(name: "Game", path: "TicTacToe/Game"),
        .testTarget(name: "GameTests", dependencies: ["Game"]),
    ]
)
