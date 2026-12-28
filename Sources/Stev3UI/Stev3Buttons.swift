import SwiftUI

/// The one prominent action on a screen: a tall rounded pill filled with the
/// theme's accent gradient (white in the default monochrome theme).
public struct Stev3PrimaryButtonStyle: ButtonStyle {
    @Environment(\.stev3Theme) private var theme
    public var height: CGFloat
    public var cornerRadius: CGFloat

    public init(height: CGFloat = 52, cornerRadius: CGFloat = 14) {
        self.height = height
        self.cornerRadius = cornerRadius
    }

    public func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 14, weight: .heavy, design: .rounded))
            .tracking(0.6)
            .foregroundStyle(theme.onAccent)
            .frame(maxWidth: .infinity)
            .frame(minHeight: height)
            .background(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(theme.accentGradient)
            )
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .strokeBorder(Color.white.opacity(theme.usesAccent ? 0.20 : 0), lineWidth: 1)
            )
            .shadow(
                color: (theme.usesAccent ? theme.accent : Color.clear).opacity(configuration.isPressed ? 0.18 : 0.36),
                radius: 16,
                x: 0,
                y: 6
            )
            .opacity(configuration.isPressed ? 0.84 : 1)
            .scaleEffect(configuration.isPressed ? 0.985 : 1)
            .animation(.easeOut(duration: 0.12), value: configuration.isPressed)
    }
}

/// Quiet outlined pill for secondary actions. Destructive variant uses the
/// danger semantic color.
public struct Stev3SecondaryButtonStyle: ButtonStyle {
    @Environment(\.stev3Theme) private var theme
    public var height: CGFloat
    public var cornerRadius: CGFloat
    public var isDestructive: Bool

    public init(height: CGFloat = 46, cornerRadius: CGFloat = 13, isDestructive: Bool = false) {
        self.height = height
        self.cornerRadius = cornerRadius
        self.isDestructive = isDestructive
    }

    public func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 13, weight: .bold, design: .rounded))
            .foregroundStyle(isDestructive ? Palette.danger : Palette.silver)
            .frame(maxWidth: .infinity)
            .frame(minHeight: height)
            .background(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(Palette.graphite.opacity(configuration.isPressed ? 0.85 : 0.55))
            )
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .strokeBorder(isDestructive ? Palette.danger.opacity(0.35) : Palette.hairline, lineWidth: 1)
            )
            .opacity(configuration.isPressed ? 0.82 : 1)
            .animation(.easeOut(duration: 0.12), value: configuration.isPressed)
    }
}

/// Small monospaced action button (copy, share, refresh) used in control rows.
public struct Stev3SmallButton: View {
    public var title: String
    public var systemImage: String
    public var action: () -> Void

    public init(title: String, systemImage: String, action: @escaping () -> Void) {
        self.title = title
        self.systemImage = systemImage
        self.action = action
    }

    public var body: some View {
        Button {
            Haptic.tap()
            action()
        } label: {
            HStack(spacing: 6) {
                Image(systemName: systemImage)
                Text(title.uppercased())
            }
            .font(.system(size: 11, weight: .bold, design: .monospaced))
            .foregroundStyle(Palette.silver)
            .frame(maxWidth: .infinity)
            .frame(height: 40)
            .background(RoundedRectangle(cornerRadius: 12, style: .continuous).fill(Palette.graphite.opacity(0.55)))
            .overlay(RoundedRectangle(cornerRadius: 12, style: .continuous).strokeBorder(Palette.hairline, lineWidth: 1))
        }
        .buttonStyle(.plain)
    }
}

/// Circular icon button for top bars and toolbars.
public struct Stev3IconButton: View {
    public var systemImage: String
    public var accessibilityLabel: String
    public var size: CGFloat
    public var tint: Color
    public var action: () -> Void

    public init(
        systemImage: String,
        accessibilityLabel: String,
        size: CGFloat = 38,
        tint: Color = Palette.silver,
        action: @escaping () -> Void
    ) {
        self.systemImage = systemImage
        self.accessibilityLabel = accessibilityLabel
        self.size = size
        self.tint = tint
        self.action = action
    }

    public var body: some View {
        Button {
            Haptic.tap()
            action()
        } label: {
            Image(systemName: systemImage)
                .font(.system(size: size * 0.37, weight: .bold))
                .foregroundStyle(tint)
                .frame(width: size, height: size)
                .background(Circle().fill(Palette.graphite.opacity(0.55)))
                .overlay(Circle().strokeBorder(Palette.hairline, lineWidth: 1))
        }
        .buttonStyle(.plain)
        .accessibilityLabel(accessibilityLabel)
    }
}
