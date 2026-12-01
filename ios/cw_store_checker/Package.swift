// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "cw_store_checker",
    platforms: [
        .iOS("15.0")
    ],
    products: [
        .library(name: "cw-store-checker", targets: ["cw_store_checker"])
    ],
    dependencies: [],
    targets: [
        .target(
            name: "cw_store_checker",
            dependencies: [],
            resources: [
                .process("PrivacyInfo.xcprivacy"),
            ]
        )
    ]
)
