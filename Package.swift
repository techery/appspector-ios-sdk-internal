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
            url: "https://api.github.com/repos/techery/appspector-ios-sdk-internal/releases/assets/897249621.zip",
            checksum: "22d86b5927b2fb938a98b671ea9a45d0e41dc33411d1bdc6e0f3e102909f85cf"
        ),
        .binaryTarget(
            name: "AppSpectorSDKE2E",
            url: "https://api.github.com/repos/techery/appspector-ios-sdk-internal/releases/assets/897250103.zip",
            checksum: "bc2d4a78875d68dad58f7c4a5ed98fa937e8dc1c5e52d84044bb63b0c31ae09e"
        ),
        .binaryTarget(
            name: "AppSpectorTVSDK",
            url: "https://api.github.com/repos/techery/appspector-ios-sdk-internal/releases/assets/897250519.zip",
            checksum: "0d152c567797a64c97482271b1e38efd0c29eb0abd37345fa41e292caa6eda05"
        ),
        .binaryTarget(
            name: "AppSpectorOSXSDK",
            url: "https://api.github.com/repos/techery/appspector-ios-sdk-internal/releases/assets/897249245.zip",
            checksum: "d36d61e7af7bb8f4dadb81499d13ba3ce4d44ab6aa72e45223785112a52b5b10"
        ),
        .binaryTarget(
            name: "themis",
            url: "https://github.com/cossacklabs/themis/releases/download/0.14.0/themis.xcframework.zip",
            checksum: "182587c9070b94e552816d3cc174d64ea0f0a64d5b19483210bcf3dcac4d2658"
        )
    ]
)
