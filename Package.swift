// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "FeatureViewer",
    platforms: [.macOS(.v13)],
    targets: [
        .executableTarget(
            name: "FeatureViewer",
            path: "FeatureViewer"
        ),
    ]
)
