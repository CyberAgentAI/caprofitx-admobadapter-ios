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
      "12.0.0"..<"13.0.0"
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
      url: "https://github.com/CyberAgentAI/caprofitx-admobadapter-ios/releases/download/4.5.0/PFXAdMobAdapter.xcframework.zip",
      checksum: "03730a80b5675a41071a535450bfcbc6532cc5f286ed663c960de4a981ccd728"
    )
  ]
)
