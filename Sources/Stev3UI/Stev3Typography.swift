import SwiftUI

public extension Font {
    /// Monospaced uppercase micro label (section headers, statuses, codes).
    static func stev3Micro(_ size: CGFloat = 11, weight: Font.Weight = .bold) -> Font {
        .system(size: size, weight: weight, design: .monospaced)
    }

    /// Heavy rounded display/wordmark face.
    static func stev3Title(_ size: CGFloat = 22) -> Font {
        .system(size: size, weight: .heavy, design: .rounded)
    }

    /// Rounded section/item heading.
    static func stev3Heading(_ size: CGFloat = 15) -> Font {
        .system(size: size, weight: .bold, design: .rounded)
    }

    /// Rounded body copy.
    static func stev3Body(_ size: CGFloat = 14, weight: Font.Weight = .regular) -> Font {
        .system(size: size, weight: weight, design: .rounded)
    }

    /// Monospaced technical copy (versions, identifiers, metadata).
    static func stev3Mono(_ size: CGFloat = 11, weight: Font.Weight = .regular) -> Font {
        .system(size: size, weight: weight, design: .monospaced)
    }
}

/// Uppercase, tracked micro label with an optional trailing detail.
public struct Stev3SectionLabel: View {
    public var text: String
    public var trailing: String?

    public init(_ text: String, trailing: String? = nil) {
        self.text = text
        self.trailing = trailing
    }

    public var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: 8) {
            Text(text.uppercased())
                .font(.system(size: 11, weight: .bold, design: .monospaced))
                .tracking(1.6)
                .foregroundStyle(Palette.silver)
            Spacer(minLength: 0)
            if let trailing {
                Text(trailing.uppercased())
                    .font(.system(size: 10, weight: .semibold, design: .monospaced))
                    .tracking(0.8)
                    .foregroundStyle(Palette.steel)
            }
        }
    }
}
