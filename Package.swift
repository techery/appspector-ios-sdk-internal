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
            url: "https://api.github.com/repos/techery/appspector-ios-sdk-internal/releases/assets/897219964.zip",
            checksum: "cfeb6c9b23ab1361405027bd7f1ebeb7f2b433aab5e0b7a851a57625b785e785"
        ),
        .binaryTarget(
            name: "AppSpectorSDKE2E",
            url: "https://api.github.com/repos/techery/appspector-ios-sdk-internal/releases/assets/897220390.zip",
            checksum: "5d5f6bf0f0a3c91fe589fb92a402d87b9e87cd44bcec7e14f5608b1f8a5bf0ca"
        ),
        .binaryTarget(
            name: "AppSpectorTVSDK",
            url: "https://api.github.com/repos/techery/appspector-ios-sdk-internal/releases/assets/897221136.zip",
            checksum: "fe2acd80d7cba59599c44aa4b23a6b2258868755455a2c86cfcbe283d88cabe9"
        ),
        .binaryTarget(
            name: "AppSpectorOSXSDK",
            url: "https://api.github.com/repos/techery/appspector-ios-sdk-internal/releases/assets/897219445.zip",
            checksum: "15cfe3ccf7bfea6359eb8fcb4645781f5a448f5c80677794927b37722b3a322b"
        ),
        .binaryTarget(
            name: "themis",
            url: "https://github.com/cossacklabs/themis/releases/download/0.14.0/themis.xcframework.zip",
            checksum: "182587c9070b94e552816d3cc174d64ea0f0a64d5b19483210bcf3dcac4d2658"
        )
    ]
)
