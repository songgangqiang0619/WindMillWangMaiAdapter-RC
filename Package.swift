// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillWangMaiAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "WangMaiAdapter", targets: ["WangMaiAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK-RC-spm.git", exact: "5.12.3"),
        .package(url: "https://github.com/bofan-sdk/AdWangMaiSDK-SPM.git", exact: "8.2.4")
    ],
    targets: [
        .binaryTarget(name: "WindMillWangMaiAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/rc/sha256/7694e0c8926e43f9d25397650b1d029a21f57c3762e91000e1d3c2fb48ec6501/WindMillWangMaiAdapter.xcframework.zip", checksum: "7694e0c8926e43f9d25397650b1d029a21f57c3762e91000e1d3c2fb48ec6501"),
        .target(name: "WangMaiAdapterSupport", dependencies: [
            .target(name: "WindMillWangMaiAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk-rc-spm"),
            .product(name: "AdWangMaiSDK", package: "adwangmaisdk-spm")
        ])
    ]
)
