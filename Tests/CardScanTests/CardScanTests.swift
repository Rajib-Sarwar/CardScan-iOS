import XCTest
import CoreML
@testable import CardScan

final class CardScanTests: XCTestCase {
    func testModelLoads() throws {
    let url = try XCTUnwrap(CSBundle.compiledModel(forResource: "SSDOcr", withExtension: "mlmodelc"))
    _ = try MLModel(contentsOf: url)
    }
    func testResourcesArePresent() throws {
        let bundle = try XCTUnwrap(CSBundle.bundle())
        XCTAssertNotNil(bundle.url(forResource: "CardScan", withExtension: "storyboardc"))
        XCTAssertNotNil(bundle.url(forResource: "card_types", withExtension: "txt"))
    }
}