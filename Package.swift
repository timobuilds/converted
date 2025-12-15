// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "MP4ToMOVConverter",
    platforms: [
        .macOS(.v11)
    ],
    products: [
        .executable(
            name: "MP4ToMOVConverter",
            targets: ["MP4ToMOVConverter"]
        )
    ],
    targets: [
        .executableTarget(
            name: "MP4ToMOVConverter",
            path: "MP4ToMOVConverter",
            sources: [
                "MP4ToMOVConverterApp.swift",
                "Converter.swift",
                "ContentView.swift"
            ]
        )
    ]
)

