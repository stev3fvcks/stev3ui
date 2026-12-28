# stev3ui

*Making the jailbreak community ready for AI and modern open-source software development.*

The shared SwiftUI design system behind [Sydia](https://github.com/stev3fvcks/Sydia)
and [fvcki0S](https://github.com/stev3fvcks/fvcki0S): an ink-dark monochrome
base, flat hairline panels, tracked monospaced micro labels, heavy rounded
display type, and exactly one brand accent per app.

```
stev3ui git repo  ── Swift Package "Stev3UI" (iOS 17+, macOS 14+, Swift 6)
   ├── Palette + Stev3Theme + Haptic        color tokens, per-app accent, haptics
   ├── Surfaces                             Stev3Background, .stev3Panel() / .panel(), .stev3Well()
   ├── Typography                           Font.stev3Title / stev3Heading / stev3Body / stev3Mono, Stev3SectionLabel
   ├── Buttons                              Stev3PrimaryButtonStyle, Stev3SecondaryButtonStyle, Stev3SmallButton, Stev3IconButton
   ├── Indicators                           Stev3StatusPill, Stev3Tag, Stev3SegmentedBar, Stev3ProgressRing, Stev3BrandTile
   ├── Rows                                 Stev3LabeledRow, Stev3MetaText, Stev3EmptyState, Stev3Chevron, Stev3ProgressBar
   └── Console                              Stev3ConsoleLine, Stev3ConsolePanel
```

## Philosophy

- **Monochrome first.** `Palette` is ink → graphite → silver → white. Errors,
  warnings and success get three semantic colors and nothing else.
- **One accent per app.** Apps opt into color with
  `Stev3Theme.brand(accent:secondary:)` and apply it once with
  `.stev3Theme(.yourTheme)`. The default is `.monochrome`: white fills, ink
  text, no tinted glows.
  - Sydia: indigo → violet (`#7F61FA` → `#A85CF2`)
  - fvcki0S: monochrome
- **Flat cards, no noise.** One fill, one hairline, generous corner radii.
- **Monospaced metadata, rounded prose.** Section labels, versions, package
  identifiers and logs are monospaced; titles and body copy are rounded.
- **No dependencies, no assets.** Pure SwiftUI + optional UIKit haptics.

## Usage

Add the package next to your app (both Sydia and fvcki0S reference it as
`../../stev3ui`):

```yaml
# project.yml (XcodeGen)
packages:
  Stev3UI:
    path: ../../stev3ui
targets:
  YourApp:
    dependencies:
      - package: Stev3UI
```

```swift
import SwiftUI
import Stev3UI

@main
struct YourApp: App {
    var body: some Scene {
        WindowGroup {
            ZStack {
                Stev3Background()
                VStack(alignment: .leading, spacing: 14) {
                    Stev3SectionLabel("Repositories", trailing: "4")
                    HStack(spacing: 10) {
                        Stev3StatusPill("Online", color: Palette.success)
                        Stev3Tag("Tweak", color: Palette.accent)
                    }
                    SydiaCard().padding(14).stev3Panel()
                    Button("Continue") {}.buttonStyle(Stev3PrimaryButtonStyle())
                }
                .padding(16)
            }
            .stev3Theme(.brand(accent: Color(red: 0.50, green: 0.38, blue: 0.98),
                               secondary: Color(red: 0.66, green: 0.36, blue: 0.95)))
            .preferredColorScheme(.dark)
        }
    }
}
```

## Components at a glance

| Component | Purpose |
| --- | --- |
| `Stev3Background` | Ink background with one static top light and an optional accent haze |
| `.stev3Panel(cornerRadius:fill:)` / `.panel()` | Flat graphite card with a hairline border |
| `.stev3Well()` | Recessed dark well for code, consoles and editors |
| `Stev3SectionLabel` | Uppercase tracked micro heading with optional trailing detail |
| `Stev3PrimaryButtonStyle` | Tall rounded pill filled with the accent gradient (white in monochrome) |
| `Stev3SecondaryButtonStyle(isDestructive:)` | Quiet outlined pill |
| `Stev3SmallButton` / `Stev3IconButton` | Compact monospaced action and circular icon buttons |
| `Stev3StatusPill` / `Stev3Tag` | Dot-labelled status capsule and tinted micro tag |
| `Stev3SegmentedBar` | Capsule segments for step/stage overviews |
| `Stev3ProgressRing` / `Stev3ProgressBar` | Gradient ring (with glow) and capsule progress bar |
| `Stev3LabeledRow` | Label/value row for detail panels |
| `Stev3EmptyState` | Centered icon/title/message panel for empty screens |
| `Stev3ConsolePanel` | Auto-scrolling monospaced log well |
| `Haptic.tap() / .pass() / .fail()` | UIKit haptics (no-ops off iOS) |

## Used by

- [Sydia](https://github.com/stev3fvcks/Sydia) — the SwiftUI package manager for modern iOS (brand accent: indigo → violet). Site: <https://sydia.dev>, official repository: <https://repo.sydia.dev/main/>.
- [fvcki0S](https://github.com/stev3fvcks/fvcki0S) — chained jailbreak app for a lab device (monochrome theme).

## Development

```sh
swift test          # package + component token tests (macOS)
```

## License

MIT — see [LICENSE](LICENSE).
