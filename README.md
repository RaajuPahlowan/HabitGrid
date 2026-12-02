<div align="center">

# HabitGrid

**A fast, private, offline habit tracker for iPhone.**
Every day you show up becomes a tile on a GitHub-style grid.

![Platform](https://img.shields.io/badge/platform-iOS%2017%2B-blue)
![Swift](https://img.shields.io/badge/Swift-5.9-orange)
![UI](https://img.shields.io/badge/UI-SwiftUI-informational)
![Storage](https://img.shields.io/badge/storage-SwiftData-success)
![Dependencies](https://img.shields.io/badge/dependencies-none-brightgreen)
![License](https://img.shields.io/badge/license-MIT-lightgrey)

</div>

<!-- Add screenshots here once you've run the app:
<p align="center">
  <img src="docs/home.png" width="240" />
  <img src="docs/detail.png" width="240" />
  <img src="docs/share.png" width="240" />
</p>
-->

---

## Why HabitGrid?

- **Fast.** One tap logs today. The heatmap is drawn with a single `Canvas` instead of hundreds of views, so scrolling stays smooth even with many habits.
- **Private.** No account, no sign-in, no analytics, no ads, no network access. Your data never leaves your phone.
- **Forgiving.** A missed day is just an empty square. Goals like "3× a week" mean a skipped day doesn't break your streak if the week still adds up.
- **Shareable.** Turn any habit into a clean image and post your streak anywhere.
- **Open source.** Clone it, run it, change it. No App Store needed.

---

## Features

### Habit tracking
- **One-tap check-in** from the home screen, with haptic feedback and an animated checkmark
- **Tap again to undo**, so a mis-tap is never a problem
- **Backfill any past day** from the monthly calendar if you forgot to log it (future days are locked)
- **Browse previous months** in the calendar with the month navigation arrows
- Create, edit, delete and **drag to reorder** habits
- Friendly empty state to get you started

### Visual progress
- **GitHub-style heatmap** for every habit, with today at the right-hand edge
  - Compact half-year grid on the home cards
  - Full 53-week year grid on the detail screen
- **Stats per habit:** current streak, best streak, total completions, and completions in the last 30 days
- A streak **doesn't reset mid-day or mid-week**: the current period gets a grace pass until it's over

### Flexible goals
- **Every day**
- **N times a week** (1–7)
- **N times a month** (1–31)

Streaks adapt to the goal: a daily habit counts days, a weekly habit counts weeks that hit the target, and a monthly habit counts months that hit the target.

### Customization
- **12 colors** and **16 icons** per habit (SF Symbols)
- Light and dark mode, following your system setting

### Share your achievements
Turn any habit into an image from its detail screen:

| Option | Choices |
| --- | --- |
| **Theme** | Dark or Light |
| **Format** | Square (1080 × 1080) or Story (1080 × 1920) |
| **Share** | The native iOS share sheet: Instagram, X, WhatsApp, Messages, AirDrop, Mail and more |
| **Save** | Straight to your Photos library |

The card shows the habit's name and icon, its year heatmap in the habit's color, and your current streak, best streak and total. Share cards use a fixed theme so they look the same no matter your phone's appearance setting.

### Privacy and performance
- 100% **offline**, works in airplane mode
- Data stored **locally with SwiftData**
- **Zero third-party dependencies**
- Stats are computed by a pure, unit-tested function rather than inside view bodies

---

## Getting started

You need a Mac with **Xcode 15 or newer** and [XcodeGen](https://github.com/yonaskolb/XcodeGen).

```bash
git clone https://github.com/<your-username>/HabitGrid.git
cd HabitGrid
brew install xcodegen
xcodegen                      # generates HabitGrid.xcodeproj from project.yml
open HabitGrid.xcodeproj
```

### Run in the simulator
Pick an iPhone simulator in Xcode and press **Run** (⌘R). No signing or setup needed.

### Run on your own iPhone (free)
1. Select the **HabitGrid** target, then **Signing & Capabilities**.
2. Choose your Apple ID under **Team** (add it in Xcode → Settings → Accounts if needed).
3. Change the bundle identifier to something unique, like `com.yourname.habitgrid`. You can also edit `PRODUCT_BUNDLE_IDENTIFIER` in `project.yml` and re-run `xcodegen`.
4. Connect your iPhone, select it as the run destination, and press **Run**.
5. On the phone, go to **Settings → General → VPN & Device Management** and trust your developer profile.

> Apps installed with a free Apple ID expire after 7 days and need to be re-installed from Xcode. A paid Apple Developer account removes that limit.

---

## Tech stack

| | |
| --- | --- |
| Language | Swift 5.9 |
| UI | SwiftUI (`Canvas`, `ImageRenderer`, `ShareLink`, `ContentUnavailableView`) |
| Storage | SwiftData |
| Architecture | Simple model + pure logic + views |
| Minimum OS | iOS 17 |
| Devices | iPhone, portrait |
| Project generation | XcodeGen |
| CI | GitHub Actions |

## Project structure

```
HabitGrid/
├── project.yml                  # XcodeGen project definition
├── HabitGrid/
│   ├── HabitGridApp.swift       # App entry point + SwiftData container
│   ├── Models/
│   │   ├── Habit.swift          # Habit model, goal periods, toggle logic
│   │   └── Completion.swift     # One row per completed day
│   ├── Logic/
│   │   ├── HabitStats.swift     # Streaks and totals (pure, unit-tested)
│   │   └── Palette.swift        # Colors, icons, hex color helper
│   └── Views/
│       ├── HabitListView.swift  # Home screen
│       ├── HabitCardView.swift  # Card with check button + heatmap
│       ├── HeatmapView.swift    # Canvas-based year grid
│       ├── HabitDetailView.swift# Stats + calendar backfill
│       ├── HabitEditView.swift  # Create / edit habit
│       ├── ShareSheetView.swift # Share preview, theme/format, save
│       └── ShareCardView.swift  # The image that gets rendered
└── HabitGridTests/
    └── HabitStatsTests.swift    # Streak and goal tests
```

## Running the tests

```bash
xcodebuild test \
  -project HabitGrid.xcodeproj \
  -scheme HabitGrid \
  -destination 'platform=iOS Simulator,name=iPhone 16'
```

The tests cover daily streaks, the mid-day grace period, broken streaks, weekly goals, and empty habits. A GitHub Actions workflow runs them on every push and pull request.

---

## Roadmap

Not built yet, but good candidates for contributions:

- [ ] Home screen widgets (needs an App Group)
- [ ] Reminders via local notifications
- [ ] Per-day notes
- [ ] Export / import (JSON or CSV)
- [ ] Habits you're quitting (track days *without* the habit)
- [ ] Month and compact list views

## Contributing

Issues and pull requests are welcome. Please keep the app **dependency-free, offline and account-free**, and add a test when you change streak or goal logic.

1. Fork the repo
2. Create a branch: `git checkout -b feature/my-idea`
3. Commit your changes and open a pull request

## License

Released under the [MIT License](LICENSE).

## Acknowledgements

Inspired by the visual, tile-based approach of habit trackers like HabitKit. HabitGrid is an independent open-source project and is not affiliated with HabitKit.
