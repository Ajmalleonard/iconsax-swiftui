import XCTest
@testable import IconsaxSwiftUI

final class IconsaxSwiftUITests: XCTestCase {

    // MARK: - IconVariant

    func testAllVariantRawValues() {
        XCTAssertEqual(IconVariant.bold.rawValue,    "bold")
        XCTAssertEqual(IconVariant.broken.rawValue,  "broken")
        XCTAssertEqual(IconVariant.bulk.rawValue,    "bulk")
        XCTAssertEqual(IconVariant.linear.rawValue,  "linear")
        XCTAssertEqual(IconVariant.outline.rawValue, "outline")
        XCTAssertEqual(IconVariant.twotone.rawValue, "twotone")
    }

    func testCaseIterableCoversAllSix() {
        XCTAssertEqual(IconVariant.allCases.count, 6)
    }

    // MARK: - Rendering Mode

    func testBulkAndTwotoneUseOriginalRendering() {
        XCTAssertFalse(IconVariant.bulk.usesTemplateRendering)
        XCTAssertFalse(IconVariant.twotone.usesTemplateRendering)
    }

    func testOtherVariantsUseTemplateRendering() {
        XCTAssertTrue(IconVariant.bold.usesTemplateRendering)
        XCTAssertTrue(IconVariant.broken.usesTemplateRendering)
        XCTAssertTrue(IconVariant.linear.usesTemplateRendering)
        XCTAssertTrue(IconVariant.outline.usesTemplateRendering)
    }

    // MARK: - Asset Naming Convention

    func testAssetNamingConvention() {
        // Verifies the expected asset name format: "<iconname>_<variant>"
        let iconName = "home"
        let variant = IconVariant.linear
        let expected = "home_linear"
        XCTAssertEqual("\(iconName)_\(variant.rawValue)", expected)
    }

    func testAssetNamingWithHyphenatedName() {
        let iconName = "search-status"
        let variant = IconVariant.bulk
        let expected = "search-status_bulk"
        XCTAssertEqual("\(iconName)_\(variant.rawValue)", expected)
    }
}
