// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "CardScan",
    defaultLocalization: "en",
    platforms: [.iOS(.v15)],
    products: [.library(name: "CardScan", targets: ["CardScan"])],
    targets: [.target(name: "CardScan", path: "CardScan/CardScan", exclude: ["CardScan.h", "Info.plist"], resources: [.process("Resources"), .process("Classes/SSDOcr.mlmodel")]), .testTarget(name: "CardScanTests", dependencies: ["CardScan"])]
)