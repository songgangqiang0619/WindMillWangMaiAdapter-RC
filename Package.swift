// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillWangMaiAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "WangMaiAdapter", targets: ["WangMaiAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK-RC.git", exact: "5.12.4"),
        .package(url: "https://github.com/bofan-sdk/AdWangMaiSDK-SPM.git", exact: "8.2.4")
    ],
    targets: [
        .binaryTarget(name: "WindMillWangMaiAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/rc/sha256/a942c86f1e1d73fba04b27b8bec7f647705b18a21bbec26761c4bcbf7df063d7/WindMillWangMaiAdapter.xcframework.zip", checksum: "a942c86f1e1d73fba04b27b8bec7f647705b18a21bbec26761c4bcbf7df063d7"),
        .target(name: "WangMaiAdapterSupport", dependencies: [
            .target(name: "WindMillWangMaiAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk-rc"),
            .product(name: "AdWangMaiSDK", package: "adwangmaisdk-spm")
        ])
    ]
)
