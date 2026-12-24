# CardScan iOS

CardScan is an iOS card-scanning library distributed with Swift Package Manager.

## Requirements

iOS 15 or later and Xcode 15 or later (Swift 5.9). Scanning requires camera access on a physical device.

## Installation

In Xcode, choose **File > Add Package Dependencies**, then enter:

`https://github.com/Rajib-Sarwar/CardScan-iOS.git`

Choose the **Branch** dependency rule and enter `main` until a version tag is available. Add the **CardScan** library to your app target. For a local checkout, choose **Add Local** and select the repository folder instead.

## Set up camera access

Add `NSCameraUsageDescription` (Privacy - Camera Usage Description) to your app's Info.plist with a message explaining why the camera is needed. iOS asks for camera permission when scanning starts.

## Present the scanner

Import `CardScan`, create a scanner, and implement `ScanDelegate`. The factory returns `nil` on an incompatible device; provide a manual-entry fallback. Dismiss the scanner from the delegate callbacks.

```swift
import UIKit
import CardScan

final class CheckoutViewController: UIViewController, ScanDelegate {
    func scanCard() {
        guard let scanner = ScanViewController.createViewController(withDelegate: self) else {
            // Show manual entry.
            return
        }
        present(scanner, animated: true)
    }

    func userDidCancel(_ scanViewController: ScanViewController) {
        scanViewController.dismiss(animated: true)
    }

    func userDidSkip(_ scanViewController: ScanViewController) {
        scanViewController.dismiss(animated: true)
        // Show manual entry.
    }

    func userDidScanCard(_ scanViewController: ScanViewController, creditCard: CreditCard) {
        // Use creditCard.number in your app's payment flow.
        scanViewController.dismiss(animated: true)
    }
}
```

Call `scanCard()` from a button or another UI action. `CreditCard.number` is a string; other fields such as `expiryMonth` and `expiryYear` are optional and may not be populated. Handle card data in your app's secure payment flow.

## Package resources and testing

SwiftPM bundles the storyboard, assets, and Core ML model with the library; no manual resource copying is needed. Open `Package.swift` in Xcode and run the package tests on an iOS Simulator. The tests check that the model and resources load. Test camera permission and scanning on a physical device.

Remote scan-statistics upload is disabled and the legacy API base URL is unset. `sendScanStats` remains for compatibility but does not upload statistics. Optional third-party payment integration has been removed.

## License

See [LICENSE](LICENSE) and the license notices retained in the source files.
