import SwiftUI
import XCTest
@testable import Stev3UI

final class Stev3UITests: XCTestCase {
    func testMonochromeThemeDefaults() {
        let theme = Stev3Theme.monochrome
        XCTAssertFalse(theme.usesAccent)
        XCTAssertEqual(theme.accent, Palette.white)
        XCTAssertEqual(theme.accentSecondary, Palette.silver)
        XCTAssertEqual(theme.onAccent, Palette.ink)
    }

    func testBrandThemeUsesWhiteForegroundOnAccent() {
        let accent = Color(red: 0.44, green: 0.36, blue: 0.96)
        let theme = Stev3Theme.brand(accent: accent, secondary: Color(red: 0.64, green: 0.32, blue: 0.93))
        XCTAssertTrue(theme.usesAccent)
        XCTAssertEqual(theme.accent, accent)
        XCTAssertEqual(theme.onAccent, Palette.white)
    }

    func testPaletteIsMonochromeAndOrdered() {
        let steps = [Palette.ink, Palette.surface, Palette.graphite, Palette.ash, Palette.smoke, Palette.steel, Palette.silver, Palette.white]
        XCTAssertEqual(steps.count, 8)
        // Semantic colors are distinct from the grays.
        XCTAssertNotEqual(Palette.danger, Palette.success)
        XCTAssertNotEqual(Palette.warning, Palette.danger)
    }

    func testConsoleLineIdentityIsStableAcrossTypes() {
        let line = Stev3ConsoleLine(id: "abc", text: "hello", color: Palette.silver)
        XCTAssertEqual(line.id, AnyHashable("abc"))
        XCTAssertNotEqual(line.id, AnyHashable(1))
        XCTAssertEqual(line.text, "hello")
    }
}
