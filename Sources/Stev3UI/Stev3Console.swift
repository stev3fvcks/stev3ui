import SwiftUI

/// One line in a ``Stev3ConsolePanel``.
public struct Stev3ConsoleLine: Identifiable {
    public let id: AnyHashable
    public var text: String
    public var color: Color

    public init<ID: Hashable>(id: ID, text: String, color: Color = Palette.silver) {
        self.id = AnyHashable(id)
        self.text = text
        self.color = color
    }
}

/// Scrollable monospaced log well with a title row, auto-scrolling to the
/// newest line. Used for live consoles and command output.
public struct Stev3ConsolePanel: View {
    public var title: String
    public var detail: String?
    public var lines: [Stev3ConsoleLine]
    public var height: CGFloat

    public init(title: String, detail: String? = nil, lines: [Stev3ConsoleLine], height: CGFloat = 200) {
        self.title = title
        self.detail = detail
        self.lines = lines
        self.height = height
    }

    private let bottomID = "stev3ui.console.bottom"

    public var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 8) {
                Text(title)
                    .font(.system(size: 11, weight: .bold, design: .monospaced))
                    .foregroundStyle(Palette.silver)
                if let detail {
                    Text(detail)
                        .font(.system(size: 9, weight: .medium, design: .monospaced))
                        .foregroundStyle(Palette.smoke)
                }
                Spacer(minLength: 0)
                Text("\(lines.count) lines")
                    .font(.system(size: 9, weight: .medium, design: .monospaced))
                    .foregroundStyle(Palette.smoke)
            }

            ScrollViewReader { proxy in
                ScrollView {
                    LazyVStack(alignment: .leading, spacing: 3) {
                        ForEach(lines) { line in
                            Text(line.text)
                                .font(.system(size: 10.5, weight: .regular, design: .monospaced))
                                .foregroundStyle(line.color)
                                .textSelection(.enabled)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .id(line.id)
                        }
                        Color.clear.frame(height: 1).id(bottomID)
                    }
                    .padding(12)
                }
                .frame(height: height)
                .stev3Well()
                .onChange(of: lines.count) { _, _ in
                    proxy.scrollTo(bottomID, anchor: .bottom)
                }
            }
        }
        .padding(14)
        .stev3Panel()
    }
}
