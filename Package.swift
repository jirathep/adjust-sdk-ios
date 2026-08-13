// swift-tools-version: 5.10
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "TDHAnalytics",
    platforms: [.iOS(.v15)],
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "TDHAnalytics",
            targets: ["TDHAnalytics"]),
    ],
    dependencies: [
      .package(url: "https://github.com/firebase/firebase-ios-sdk.git", "9.0.0" ..< "11.0.0"),
      .package(url: "https://github.com/AppsFlyerSDK/AppsFlyerFramework.git", from: "6.1.0"),
    ],
    targets: [
        .target(
            name: "TDHAnalytics",
            dependencies: [
              .product(name: "FirebaseAnalytics", package: "firebase-ios-sdk"),
              .product(name: "AppsFlyerLib", package: "AppsFlyerFramework"),
            ]),
    ]
)
