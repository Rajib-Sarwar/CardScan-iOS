# CardScan iOS

An iOS card-scanning library packaged for Swift Package Manager.

## Requirements

iOS 15 or later and Xcode with Swift 5.9 or later. Scanning requires camera access on a physical device.

## Installation

In Xcode, choose File > Add Package Dependencies and add this repository, then select the CardScan library product. For a local checkout, use Add Local and select this folder. Until version tags are published, choose the Branch dependency rule and enter `main`.

## Use

Add NSCameraUsageDescription to the host app's Info.plist. Import CardScan, create a ScanViewController with createViewController(withDelegate:), and implement ScanDelegate to receive scan and cancellation events.

## Behavior and testing

Remote scan-statistics upload is disabled and the legacy API base URL is unset. The sendScanStats property remains for compatibility but does not upload statistics. Optional third-party payment integration has been removed.

The package builds for the generic iOS Simulator. Camera and scanning behavior still need testing on a physical device.

## License

See LICENSE and the license notices retained in the source files.
