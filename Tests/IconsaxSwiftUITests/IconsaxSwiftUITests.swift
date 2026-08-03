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

    func testAllVariantsUseTemplateRendering() {
        // Mathematically, bulk and twotone use path opacity (opacity="0.4")
        // Template rendering preserves the alpha/opacity channel while applying .foregroundColor()
        for variant in IconVariant.allCases {
            XCTAssertTrue(variant.usesTemplateRendering, "\(variant) should use template rendering for full tintability")
        }
    }

    // MARK: - Asset Naming Convention

    func testAssetNamingConvention() {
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
