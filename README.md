# HabitGrid

A fast, private, offline habit tracker for iPhone. Every day you show up becomes a tile on a GitHub-style grid. No account, no ads, no backend, and all data stays on your device.

## Features

- One-tap check-in, plus backfill any past day from the calendar
- GitHub-style year heatmap for every habit (drawn with a single `Canvas`, so it stays fast)
- Current and best streaks, totals and a 30-day count
- Flexible goals: every day, N× a week, or N× a month
- **Share your progress as an image**: dark/light theme, square (1080×1080) or story (1080×1920) format, with the iOS share sheet (Instagram, X, WhatsApp, Messages…) or save to Photos
- 12 colors, 16 icons, dark mode support
- SwiftUI + SwiftData, iOS 17+, no third-party dependencies

## Run it (no App Store needed)

You need a Mac with **Xcode 15+** and [XcodeGen](https://github.com/yonaskolb/XcodeGen).

```bash
git clone https://github.com/<your-username>/HabitGrid.git
cd HabitGrid
brew install xcodegen
xcodegen            # generates HabitGrid.xcodeproj from project.yml
open HabitGrid.xcodeproj
```

Then in Xcode:

**Simulator:** pick an iPhone simulator and press Run (⌘R). That's it.

**Your own iPhone (free):**
1. Select the `HabitGrid` target → *Signing & Capabilities*.
2. Choose your Apple ID under *Team* (add it in Xcode → Settings → Accounts if needed).
3. Change the bundle identifier to something unique, e.g. `com.yourname.habitgrid`. You can also change `PRODUCT_BUNDLE_IDENTIFIER` in `project.yml` and re-run `xcodegen`.
4. Plug in your iPhone, select it as the run destination and press Run.
5. On the phone: Settings → General → VPN & Device Management → trust your developer profile.

> Apps installed with a free Apple ID expire after 7 days and must be re-installed from Xcode. A paid Apple Developer account lifts this limit.

## Project layout

```
HabitGrid/
├── project.yml                 # XcodeGen project definition
├── HabitGrid/
│   ├── HabitGridApp.swift
│   ├── Models/                 # Habit, Completion (SwiftData)
│   ├── Logic/                  # HabitStats (pure, tested), Palette
│   └── Views/                  # List, card, heatmap, detail, edit, share
└── HabitGridTests/             # streak/goal unit tests
```

## Run the tests

```bash
xcodebuild test -scheme HabitGrid -destination 'platform=iOS Simulator,name=iPhone 16'
```

## Roadmap ideas

- Home screen widgets (needs an App Group, which may require a paid developer account)
- Reminders / local notifications
- Per-day notes
- Export / import (JSON or CSV)

## Contributing

Issues and pull requests are welcome. Please keep the app dependency-free, offline and account-free.

## License

MIT, see [LICENSE](LICENSE).
