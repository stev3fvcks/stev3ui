import SwiftUI

/// Label/value row used inside detail panels.
public struct Stev3LabeledRow: View {
    public var label: String
    public var value: String
    public var monospaced: Bool
    public var valueColor: Color

    public init(_ label: String, value: String, monospaced: Bool = false, valueColor: Color = Palette.white) {
        self.label = label
        self.value = value
        self.monospaced = monospaced
        self.valueColor = valueColor
    }

    public var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: 12) {
            Text(label)
                .font(.system(size: 14, weight: .medium, design: .rounded))
                .foregroundStyle(Palette.steel)
            Spacer(minLength: 8)
            Text(value)
                .font(monospaced ? .system(size: 12, weight: .medium, design: .monospaced) : .system(size: 14, weight: .semibold, design: .rounded))
                .foregroundStyle(valueColor)
                .multilineTextAlignment(.trailing)
                .textSelection(.enabled)
        }
        .padding(.vertical, 2)
    }
}

/// Compact monospaced caption used under titles and in metadata lines.
public struct Stev3MetaText: View {
    public var text: String
    public var color: Color

    public init(_ text: String, color: Color = Palette.steel) {
        self.text = text
        self.color = color
    }

    public var body: some View {
        Text(text)
            .font(.system(size: 10.5, weight: .medium, design: .monospaced))
            .foregroundStyle(color)
            .lineLimit(2)
    }
}

/// Centered empty/placeholder state inside a panel.
public struct Stev3EmptyState: View {
    public var systemImage: String
    public var title: String
    public var message: String

    public init(systemImage: String, title: String, message: String) {
        self.systemImage = systemImage
        self.title = title
        self.message = message
    }

    public var body: some View {
        VStack(spacing: 14) {
            ZStack {
                Circle().fill(Palette.graphite.opacity(0.6))
                Circle().strokeBorder(Palette.hairline, lineWidth: 1)
                Image(systemName: systemImage)
                    .font(.system(size: 24, weight: .semibold))
                    .foregroundStyle(Palette.silver)
            }
            .frame(width: 68, height: 68)
            Text(title)
                .font(.system(size: 19, weight: .heavy, design: .rounded))
                .foregroundStyle(Palette.white)
                .multilineTextAlignment(.center)
            Text(message)
                .font(.system(size: 14, weight: .regular, design: .rounded))
                .foregroundStyle(Palette.steel)
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(26)
        .frame(maxWidth: .infinity)
        .stev3Panel(cornerRadius: 20)
    }
}

/// Small chevron used at the end of navigable cards.
public struct Stev3Chevron: View {
    public init() {}

    public var body: some View {
        Image(systemName: "chevron.right")
            .font(.system(size: 11, weight: .bold))
            .foregroundStyle(Palette.smoke)
    }
}

/// Capsule progress bar with an optional label, used for downloads/queues.
public struct Stev3ProgressBar: View {
    @Environment(\.stev3Theme) private var theme
    public var progress: Double

    public init(progress: Double) {
        self.progress = progress
    }

    public var body: some View {
        GeometryReader { proxy in
            ZStack(alignment: .leading) {
                Capsule().fill(Palette.graphite)
                Capsule()
                    .fill(theme.accentGradient)
                    .frame(width: max(4, proxy.size.width * max(0, min(1, progress))))
            }
        }
        .frame(height: 5)
        .accessibilityHidden(true)
    }
}
