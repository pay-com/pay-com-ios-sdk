// swift-tools-version: 5.9
// Generated for each release of the Pay.com iOS SDK (1.0.1): don't edit by hand.
//
// The Pay.com iOS SDK as prebuilt XCFrameworks, attached to this repository's GitHub Releases.
// Binary targets can't declare dependencies, so each product lists every framework it needs.
import PackageDescription

let package = Package(
    name: "pay-com-ios-sdk",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "PayCheckout", targets: ["PayCheckout", "PayCSE", "PayCore", "PayElements", "PayThreeDS"]),
        .library(name: "PayCore", targets: ["PayCore"]),
        .library(name: "PayElements", targets: ["PayElements", "PayCore"]),
        .library(name: "PayThreeDS", targets: ["PayThreeDS", "PayCore"]),
        .library(name: "PayCSE", targets: ["PayCSE"]),
        .library(name: "PayDropIn", targets: ["PayDropIn", "PayCSE", "PayCore", "PayElements", "PayThreeDS", "PayCheckout"]),
        .library(name: "PayLinkOut", targets: ["PayLinkOut"]),
    ],
    targets: [
        .binaryTarget(
            name: "PayCSE",
            url: "https://github.com/pay-com/pay-com-ios-sdk/releases/download/1.0.1/PayCSE.xcframework.zip",
            checksum: "7d32882ec6583e5e040962cbdaa8257528be8f690e76996e93981b031eacd517"
        ),
        .binaryTarget(
            name: "PayCore",
            url: "https://github.com/pay-com/pay-com-ios-sdk/releases/download/1.0.1/PayCore.xcframework.zip",
            checksum: "dea7f4b99e64c402c781b1890f891d0d3d549b8411cab3ef9793f21fa40543f7"
        ),
        .binaryTarget(
            name: "PayElements",
            url: "https://github.com/pay-com/pay-com-ios-sdk/releases/download/1.0.1/PayElements.xcframework.zip",
            checksum: "b8a3cf1b69bcd599248d8f303e4e7a22b4b87ea69cbd34c3608244b068475647"
        ),
        .binaryTarget(
            name: "PayThreeDS",
            url: "https://github.com/pay-com/pay-com-ios-sdk/releases/download/1.0.1/PayThreeDS.xcframework.zip",
            checksum: "5631617bc93c687ac92aa45649ec2fb3391a9ca4890c2128293882f9acbd0dd8"
        ),
        .binaryTarget(
            name: "PayCheckout",
            url: "https://github.com/pay-com/pay-com-ios-sdk/releases/download/1.0.1/PayCheckout.xcframework.zip",
            checksum: "687375a1e2fd736db350c490eb3d8b12ebca55d989f2cdff50ca85d90c143ee2"
        ),
        .binaryTarget(
            name: "PayDropIn",
            url: "https://github.com/pay-com/pay-com-ios-sdk/releases/download/1.0.1/PayDropIn.xcframework.zip",
            checksum: "ac7805119648dc54d76288d9f87f0ca417c5061dafd043b1937233114b8675ac"
        ),
        .binaryTarget(
            name: "PayLinkOut",
            url: "https://github.com/pay-com/pay-com-ios-sdk/releases/download/1.0.1/PayLinkOut.xcframework.zip",
            checksum: "7193c3d687a1798f562ec7d85a7071b1084214aa08075c16db87decd4e7fe192"
        ),
    ]
)
