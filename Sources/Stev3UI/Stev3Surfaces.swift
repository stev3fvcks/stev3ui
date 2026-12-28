import SwiftUI

/// Ink background with one static, barely-there light from the top and an
/// optional low, wide accent haze when the active theme has a brand accent.
public struct Stev3Background: View {
    @Environment(\.stev3Theme) private var theme
    public var showsAccentHaze: Bool

    public init(showsAccentHaze: Bool = true) {
        self.showsAccentHaze = showsAccentHaze
    }

    public var body: some View {
        ZStack {
            Palette.ink
            RadialGradient(
                colors: [Color.white.opacity(0.07), Color.clear],
                center: UnitPoint(x: 0.5, y: -0.15),
                startRadius: 10,
                endRadius: 520
            )
            if showsAccentHaze, theme.usesAccent {
                RadialGradient(
                    colors: [theme.accent.opacity(0.16), theme.accentSecondary.opacity(0.06), Color.clear],
                    center: UnitPoint(x: 0.95, y: 1.08),
                    startRadius: 10,
                    endRadius: 480
                )
            }
        }
        .ignoresSafeArea()
    }
}

/// Flat dark card: one fill, one hairline. No glow.
public struct Stev3PanelModifier: ViewModifier {
    public var cornerRadius: CGFloat
    public var fill: Color?

    public init(cornerRadius: CGFloat = 16, fill: Color? = nil) {
        self.cornerRadius = cornerRadius
        self.fill = fill
    }

    public func body(content: Content) -> some View {
        content
            .background(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(fill ?? Palette.graphite.opacity(0.55))
            )
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .strokeBorder(Palette.hairline, lineWidth: 1)
            )
    }
}

/// Recessed well for consoles, editors and code blocks.
public struct Stev3WellModifier: ViewModifier {
    public var cornerRadius: CGFloat

    public init(cornerRadius: CGFloat = 12) {
        self.cornerRadius = cornerRadius
    }

    public func body(content: Content) -> some View {
        content
            .background(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(Color.black.opacity(0.55))
            )
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .strokeBorder(Palette.hairline, lineWidth: 1)
            )
    }
}

public extension View {
    /// Flat dark card used for every grouped surface in stev3ui.
    func stev3Panel(cornerRadius: CGFloat = 16, fill: Color? = nil) -> some View {
        modifier(Stev3PanelModifier(cornerRadius: cornerRadius, fill: fill))
    }

    /// Original fvcki0S spelling of ``stev3Panel(cornerRadius:fill:)``.
    func panel() -> some View {
        stev3Panel()
    }

    /// Inset, darker well for code, consoles and text editors.
    func stev3Well(cornerRadius: CGFloat = 12) -> some View {
        modifier(Stev3WellModifier(cornerRadius: cornerRadius))
    }
}

/// Hairline divider that matches the panel borders.
public struct Stev3Divider: View {
    public init() {}

    public var body: some View {
        Rectangle()
            .fill(Palette.hairline)
            .frame(height: 1)
    }
}

/// A redacted-looking placeholder bar for loading states.
public struct Stev3PlaceholderBar: View {
    public var width: CGFloat?
    public var height: CGFloat

    public init(width: CGFloat? = nil, height: CGFloat = 12) {
        self.width = width
        self.height = height
    }

    public var body: some View {
        RoundedRectangle(cornerRadius: height / 2, style: .continuous)
            .fill(Palette.graphite.opacity(0.7))
            .frame(width: width, height: height)
    }
}
