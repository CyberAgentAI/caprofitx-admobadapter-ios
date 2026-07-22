// swift-tools-version:5.10
import PackageDescription

let package = Package(
  name: "PFXAdMobAdapter",
  platforms: [
    .iOS(.v13)
  ],
  products: [
    .library(
      name: "PFXAdMobAdapter",
      targets: ["PFXAdMobAdapterTarget"]
    ),
  ],
  dependencies: [
    .package(
      url: "https://github.com/CyberAgent/caprofitx-sdk-ios.git",
      "4.7.0"..<"5.0.0"
    ),
    .package(
      url: "https://github.com/googleads/swift-package-manager-google-mobile-ads.git",
      "13.0.0"..<"14.0.0"
    ),
  ],
  targets: [
    .target(
      name: "PFXAdMobAdapterTarget",
      dependencies: [
        .target(name: "PFXAdMobAdapter"),
        .product(name: "ProFitXSDK", package: "caprofitx-sdk-ios"),
        .product(name: "GoogleMobileAds", package: "swift-package-manager-google-mobile-ads"),
      ],
      path: "PFXAdMobAdapterTarget"
    ),
    .binaryTarget(
      name: "PFXAdMobAdapter",
      url: "https://github.com/CyberAgentAI/caprofitx-admobadapter-ios/releases/download/4.7.0/PFXAdMobAdapter.xcframework.zip",
      checksum: "4adcda4352a595762eb94e83ebf53d43b70494a1ab04d125e4d0d031614f4eda"
    )
  ]
)
