import SwiftUI
#if canImport(UIKit)
import UIKit
#endif

/// The stev3ui color system: ink, white and the gray steps in between, taken
/// from the stev3fvcks avatar. Monochrome is the base language; apps may add a
/// single brand accent through ``Stev3Theme``.
public enum Palette {
    public static let white = Color(white: 1.00)
    public static let silver = Color(white: 0.80)
    public static let steel = Color(white: 0.60)
    public static let smoke = Color(white: 0.42)
    public static let ash = Color(white: 0.27)
    public static let graphite = Color(white: 0.14)
    public static let surface = Color(white: 0.075)
    public static let ink = Color(white: 0.018)

    public static let hairline = Color.white.opacity(0.10)
    public static let hairlineStrong = Color.white.opacity(0.22)

    // Semantic colors, used sparingly for status only (errors, warnings, success).
    public static let danger = Color(red: 1.00, green: 0.44, blue: 0.47)
    public static let warning = Color(red: 1.00, green: 0.72, blue: 0.36)
    public static let success = Color(red: 0.45, green: 0.88, blue: 0.64)
}

/// Per-app brand accent layered on top of the monochrome palette.
///
/// The default is ``monochrome``: white fills, ink text, no tinted glows. An
/// app opts into color with ``brand(accent:secondary:)`` and applies it once at
/// the root using ``SwiftUI/View/stev3Theme(_:)``.
public struct Stev3Theme: Sendable, Equatable {
    public var accent: Color
    public var accentSecondary: Color
    public var usesAccent: Bool

    public init(accent: Color = Palette.white, accentSecondary: Color = Palette.silver, usesAccent: Bool = false) {
        self.accent = accent
        self.accentSecondary = accentSecondary
        self.usesAccent = usesAccent
    }

    public static let monochrome = Stev3Theme()

    public static func brand(accent: Color, secondary: Color) -> Stev3Theme {
        Stev3Theme(accent: accent, accentSecondary: secondary, usesAccent: true)
    }

    /// Gradient used for primary button fills, brand marks and progress rings.
    public var accentGradient: LinearGradient {
        LinearGradient(
            colors: usesAccent ? [accent, accentSecondary] : [Palette.white, Palette.white],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }

    /// Foreground color that sits on top of ``accentGradient``.
    public var onAccent: Color {
        usesAccent ? Palette.white : Palette.ink
    }
}

private struct Stev3ThemeKey: EnvironmentKey {
    static let defaultValue = Stev3Theme.monochrome
}

public extension EnvironmentValues {
    /// The active stev3ui theme. Defaults to ``Stev3Theme/monochrome``.
    var stev3Theme: Stev3Theme {
        get { self[Stev3ThemeKey.self] }
        set { self[Stev3ThemeKey.self] = newValue }
    }
}

public extension View {
    /// Applies a stev3ui theme to this view and its descendants.
    func stev3Theme(_ theme: Stev3Theme) -> some View {
        environment(\.stev3Theme, theme)
    }
}

/// Haptic helpers. No-ops on platforms without UIKit.
@MainActor
public enum Haptic {
    public static func tap() {
        #if canImport(UIKit)
        UIImpactFeedbackGenerator(style: .light).impactOccurred()
        #endif
    }

    public static func pass() {
        #if canImport(UIKit)
        UINotificationFeedbackGenerator().notificationOccurred(.success)
        #endif
    }

    public static func fail() {
        #if canImport(UIKit)
        UINotificationFeedbackGenerator().notificationOccurred(.error)
        #endif
    }
}
