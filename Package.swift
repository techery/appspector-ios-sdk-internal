// swift-tools-version:5.3
import PackageDescription

let package = Package(
    name: "AppSpector",
    platforms: [
        .iOS("15.0"), .tvOS("15.0"), .macOS("12.0")
    ],
    products: [
        .library(
            name: "AppSpector",
            targets: ["AppSpectorSDK", "AppSpectorTVSDK", "AppSpectorOSXSDK"]),
        // End-to-end encrypted SDK. themis is listed here so Xcode links and embeds it:
        // binary targets can't declare dependencies (swiftlang/swift-package-manager#4449)
        .library(
            name: "AppSpectorE2E",
            targets: ["AppSpectorSDKE2E", "themis"])
    ],
    targets: [
        .binaryTarget(
            name: "AppSpectorSDK",
            url: "https://github.com/techery/appspector-ios-sdk-internal/releases/download/1.5.1/AppSpectorSDK.xcframework.zip",
            checksum: "802c6e8b90e37122b5e153a6a3ae1c7625e3c56e2a02992342fc99ee8618cdf8"
        ),
        .binaryTarget(
            name: "AppSpectorSDKE2E",
            url: "https://github.com/techery/appspector-ios-sdk-internal/releases/download/1.5.1/AppSpectorSDKE2E.xcframework.zip",
            checksum: "040448d54c2138e066dcc36ddcbbb2e062b985da51e18e31b39d70d73348fb38"
        ),
        .binaryTarget(
            name: "AppSpectorTVSDK",
            url: "https://github.com/techery/appspector-ios-sdk-internal/releases/download/1.5.1/AppSpectorTVSDK.xcframework.zip",
            checksum: "14c2cb3a7526bbe6ceb5cf65fa9f8c6fc94acb4dd1855d55d715501278b1998d"
        ),
        .binaryTarget(
            name: "AppSpectorOSXSDK",
            url: "https://github.com/techery/appspector-ios-sdk-internal/releases/download/1.5.1/AppSpectorOSXSDK.xcframework.zip",
            checksum: "d78db48ee0c9feac3f2e472d383181c8db47c786e2aa303182654fb2a54d3952"
        ),
        .binaryTarget(
            name: "themis",
            url: "https://github.com/cossacklabs/themis/releases/download/0.14.0/themis.xcframework.zip",
            checksum: "182587c9070b94e552816d3cc174d64ea0f0a64d5b19483210bcf3dcac4d2658"
        )
    ]
)
