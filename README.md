# Pay.com iOS SDK

Pay.com's iOS SDK: a ready-made payment sheet (`PayDropIn`), or headless card payments with
SDK-owned card fields; 3-D Secure and payment method redirects either way. iOS 15 or later.

This repository holds the SDK as prebuilt XCFrameworks, attached to each
[release](https://github.com/pay-com/pay-com-ios-sdk/releases), for Swift Package Manager.

## Install

In Xcode, choose File > Add Package Dependencies and enter `https://github.com/pay-com/pay-com-ios-sdk`. Or, in
`Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/pay-com/pay-com-ios-sdk", from: "1.0.1"),
],
targets: [
    .target(
        name: "MyApp",
        dependencies: [
            .product(name: "PayCheckout", package: "pay-com-ios-sdk"),
            .product(name: "PayDropIn", package: "pay-com-ios-sdk"),
        ]
    ),
]
```

Add the products you use (`PayCheckout`, `PayCore`, `PayElements`, `PayThreeDS`, `PayCSE`, `PayDropIn`, `PayLinkOut`). Each brings the frameworks it needs, and Xcode embeds and
signs them in your app.

| Product | What |
|---|---|
| `PayCheckout` | The headless API: `PayCheckout`, `PayPaymentRequest`, `PayResult`, `handleReturn`, Apple Pay, `updateDetails`, partial approval. |
| `PayDropIn` | The drop-in: a sheet (`PayDropIn`) or a view in your own screen (`PayEmbeddedDropInView`). |
| `PayElements` | SDK-owned UIKit card fields: `PayCardNumberField`, `PayExpiryField`, `PayCVCField`, `PayNameField`, `PayCardFields`. |
| `PayThreeDS` | 3-D Secure, used by `PayCheckout`. It has no API of its own. |
| `PayCSE` | Client-side encryption of a card or a CVC. Available once Pay.com enables client-side encryption for your account. |
| `PayCore` | Models, `PayError`, `PayResult`, `PaySDK`. |
| `PayLinkOut` | Opens a checkout your server created in the browser, under the store rules. No other product needed. |

## Drop-in

```swift
import PayCheckout
import PayDropIn

let checkout = try await PayCheckout(clientSecret: secret, configuration: .init(returnURL: URL(string: "myshop://pay")!))
switch await PayDropIn(checkout: checkout, configuration: .init(merchantDisplayName: "My Shop")).present(from: self) {
case .succeeded, .processing: break  // verify on your server, then fulfil
case .canceled: break                // the shopper closed the sheet
case .failed: break                  // the session can't be paid any more: create a new one
case .partialApprovalRequired: break // decide with the checkout
}
```

The SDK's text comes in 23 languages. Its privacy manifests (`PrivacyInfo.xcprivacy`, in
`PayCore.framework` and `PayLinkOut.framework`) show in your app's privacy report. What changed in
each version is in the release notes.

## License

MIT, see [LICENSE](LICENSE). `PayCSE.framework` includes mlkem-native, under its own license: see
[THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).
