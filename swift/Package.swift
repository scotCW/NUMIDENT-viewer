// swift-tools-version:5.10
import PackageDescription
import Foundation

// The app ships as two builds from the same code: macOS 13+ (the default) and macOS 12.
// `build-app.sh --macos12` sets NUMIDENT_MACOS12=1 for the second one.
let macOS12 = ProcessInfo.processInfo.environment["NUMIDENT_MACOS12"] == "1"

let package = Package(
    name: "NumidentViewer",
    platforms: [macOS12 ? .macOS(.v12) : .macOS(.v13)],
    products: [
        .library(name: "NumidentCore", targets: ["NumidentCore"]),
        .executable(name: "NumidentViewer", targets: ["NumidentViewer"]),
        .executable(name: "numident-cli", targets: ["numident-cli"]),
        .executable(name: "numident-gen", targets: ["numident-gen"]),
    ],
    targets: [
        .target(name: "NumidentCore"),
        .executableTarget(name: "NumidentViewer", dependencies: ["NumidentCore"]),
        .executableTarget(name: "numident-cli", dependencies: ["NumidentCore"]),
        .executableTarget(name: "numident-gen", dependencies: ["NumidentCore"]),
        .testTarget(name: "NumidentCoreTests", dependencies: ["NumidentCore"]),
    ]
)
