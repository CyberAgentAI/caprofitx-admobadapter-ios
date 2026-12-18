// swift-tools-version:5.10
import PackageDescription

let package = Package(
  name: "PFXAdMobAdapter",
  platforms: [
    .iOS(.v15)
  ],
  products: [
    .library(
      name: "PFXAdMobAdapter",
      targets: ["PFXAdMobAdapterTarget"]
    ),
  ],
  dependencies: [
    .package(
      url: "https://github.com/CyberAgentAI/caprofitx-sdk-ios.git",
      "5.0.0-rc.1"..<"6.0.0"
    ),
  ],
  targets: [
    .target(
      name: "PFXAdMobAdapterTarget",
      dependencies: [
        .target(name: "PFXAdMobAdapter"),
        .product(name: "ProFitXSDK", package: "caprofitx-sdk-ios"),
      ],
      path: "PFXAdMobAdapterTarget"
    ),
    .binaryTarget(
      name: "PFXAdMobAdapter",
      url: "https://github.com/CyberAgentAI/caprofitx-admobadapter-ios/releases/download/5.0.0-rc.1/PFXAdMobAdapter.xcframework.zip",
      checksum: "0e24ee42ddfd043db1165b4e06d1351bcfe2e322b921ab19e66bc8bb65b41a54"
    )
  ]
)
