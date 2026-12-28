import SwiftUI

/// Capsule with a status dot and a tracked monospaced label.
public struct Stev3StatusPill: View {
    public var text: String
    public var color: Color
    public var showsDot: Bool

    public init(_ text: String, color: Color = Palette.silver, showsDot: Bool = true) {
        self.text = text
        self.color = color
        self.showsDot = showsDot
    }

    public var body: some View {
        HStack(spacing: 6) {
            if showsDot {
                Circle()
                    .fill(color)
                    .frame(width: 6, height: 6)
            }
            Text(text.uppercased())
                .font(.system(size: 10, weight: .bold, design: .monospaced))
                .tracking(1.2)
                .foregroundStyle(color)
                .lineLimit(1)
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 6)
        .background(Capsule().fill(Palette.graphite.opacity(0.6)))
        .overlay(Capsule().strokeBorder(Palette.hairline, lineWidth: 1))
    }
}

/// Compact tinted label (NEW, UPDATE, REMOVED, section tags).
public struct Stev3Tag: View {
    public var text: String
    public var color: Color

    public init(_ text: String, color: Color = Palette.silver) {
        self.text = text
        self.color = color
    }

    public var body: some View {
        Text(text.uppercased())
            .font(.system(size: 9, weight: .bold, design: .monospaced))
            .tracking(1.0)
            .foregroundStyle(color)
            .padding(.horizontal, 7)
            .padding(.vertical, 3)
            .background(Capsule().fill(color.opacity(0.16)))
            .overlay(Capsule().strokeBorder(color.opacity(0.28), lineWidth: 1))
            .fixedSize()
    }
}

/// Row of capsule segments used for step/stage overviews.
public struct Stev3SegmentedBar: View {
    public struct Segment: Sendable {
        public var color: Color?
        public var outlined: Bool

        public init(color: Color? = nil, outlined: Bool = false) {
            self.color = color
            self.outlined = outlined
        }
    }

    public var segments: [Segment]

    public init(segments: [Segment]) {
        self.segments = segments
    }

    public var body: some View {
        HStack(spacing: 4) {
            ForEach(segments.indices, id: \.self) { index in
                let segment = segments[index]
                Capsule()
                    .fill(segment.color ?? Color.clear)
                    .frame(height: 4)
                    .overlay(
                        Capsule().strokeBorder(Palette.hairline, lineWidth: segment.outlined ? 1 : 0)
                    )
            }
        }
        .accessibilityHidden(true)
    }
}

/// Circular progress ring with an optional glow. A `nil` progress renders an
/// indeterminate spinner in the same footprint.
public struct Stev3ProgressRing: View {
    @Environment(\.stev3Theme) private var theme
    public var progress: Double?
    public var size: CGFloat
    public var lineWidth: CGFloat
    public var showsGlow: Bool

    public init(progress: Double? = nil, size: CGFloat = 96, lineWidth: CGFloat = 8, showsGlow: Bool = true) {
        self.progress = progress
        self.size = size
        self.lineWidth = lineWidth
        self.showsGlow = showsGlow
    }

    private var ringColors: [Color] {
        theme.usesAccent
            ? [theme.accent, theme.accentSecondary, theme.accent]
            : [Palette.white, Palette.silver, Palette.white]
    }

    public var body: some View {
        ZStack {
            Circle()
                .stroke(Palette.graphite, lineWidth: lineWidth)
            if let progress {
                Circle()
                    .trim(from: 0, to: max(0.02, min(1, progress)))
                    .stroke(
                        AngularGradient(colors: ringColors, center: .center),
                        style: StrokeStyle(lineWidth: lineWidth, lineCap: .round)
                    )
                    .rotationEffect(.degrees(-90))
                    .shadow(
                        color: (theme.usesAccent ? theme.accent : Palette.white).opacity(showsGlow ? 0.45 : 0),
                        radius: showsGlow ? 10 : 0
                    )
                    .animation(.easeInOut(duration: 0.35), value: progress)
            } else {
                ProgressView()
                    .tint(theme.usesAccent ? theme.accent : Palette.white)
            }
        }
        .frame(width: size, height: size)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Progress")
        .accessibilityValue(progress.map { "\(Int(($0 * 100).rounded())) percent" } ?? "In progress")
    }
}

/// Small glowing brand mark: a rounded tile with an SF Symbol or custom view.
public struct Stev3BrandTile: View {
    @Environment(\.stev3Theme) private var theme
    public var systemImage: String
    public var size: CGFloat

    public init(systemImage: String, size: CGFloat = 38) {
        self.systemImage = systemImage
        self.size = size
    }

    public var body: some View {
        RoundedRectangle(cornerRadius: size * 0.28, style: .continuous)
            .fill(theme.accentGradient)
            .frame(width: size, height: size)
            .overlay(
                RoundedRectangle(cornerRadius: size * 0.28, style: .continuous)
                    .strokeBorder(Color.white.opacity(0.22), lineWidth: 1)
            )
            .overlay(
                Image(systemName: systemImage)
                    .font(.system(size: size * 0.44, weight: .bold))
                    .foregroundStyle(theme.onAccent)
            )
            .shadow(color: (theme.usesAccent ? theme.accent : Color.clear).opacity(0.35), radius: 10, y: 4)
    }
}
