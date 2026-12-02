<div align="center">

# HabitGrid

**Show up today. Watch the year fill in.**

A fast, private, offline habit tracker for iPhone. Every day you do the thing becomes a tile on a GitHub-style grid, and a missed day is just an empty square.

![Platform](https://img.shields.io/badge/platform-iOS%2017%2B-blue)
![Swift](https://img.shields.io/badge/Swift-5.9-orange)
![UI](https://img.shields.io/badge/UI-SwiftUI-informational)
![Storage](https://img.shields.io/badge/storage-SwiftData-informational)
![License](https://img.shields.io/badge/license-MIT-green)
![No account](https://img.shields.io/badge/account-none-success)

</div>

<!--
Add screenshots here once you have them, for example:
<p align="center">
  <img src="docs/home.png" width="240" />
  <img src="docs/detail.png" width="240" />
  <img src="docs/share.png" width="240" />
</p>
-->

---

## Why HabitGrid?

Most habit apps ask for an account, a subscription, a daily notification budget, and a lot of your attention. They also tend to punish you: miss one day and your 40-day streak is gone, so you quit.

HabitGrid is built around a different idea: **consistency over perfection**.

- You can see your effort at a glance. A full grid is motivating, and a few gaps don't erase it.
- Logging takes one tap. If it takes longer than the habit itself, you stop logging.
- Your data stays on your phone. No sign-up, no server, no tracking.

## How it fits into your day

| When | What you do | What HabitGrid gives you |
|------|-------------|--------------------------|
| **Morning** | Open the app, tap the circle next to *Drink water* or *Morning run* | A tile is filled in and your streak goes up, in under two seconds |
| **During the day** | Finish a workout, read your pages, write your journal entry | Each habit has its own colour and icon, so your list reads like a quick routine checklist |
| **Evening** | Forgot to log yesterday? Open the habit and tap that date in the calendar | Backfilling is instant, and your streak and stats update immediately |
| **Weekly** | Glance at the grid and the stats | See which habits are sticking and which are slipping, without any guilt screens |
| **Milestones** | Hit a long streak or finish a great month | Share an image of your grid to Instagram, X, WhatsApp, or save it to Photos |

### What it can do for you

- **Make progress visible.** A year-long heatmap turns "I think I've been doing okay" into something you can actually see.
- **Reduce all-or-nothing thinking.** Weekly and monthly goals (like "3× a week") mean a missed Tuesday doesn't ruin a good week. An empty tile is just an empty tile.
- **Build accountability.** Sharing a streak card with friends or followers is a lightweight way to commit publicly to a habit.
- **Stay low-friction.** No onboarding quiz, no profile, no account. Name it, colour it, start tapping.
- **Respect your privacy.** Everything is stored locally on your device. Nothing leaves your phone unless you choose to share an image.

---

## Features

### Tracking

- **One-tap check-in.** Tap the circle on a habit's card to log today; tap again to undo. Haptic feedback confirms the tap.
- **Calendar backfill.** Open any habit and tap any past day in the monthly calendar to log or clear it. Move between months with the arrows. Future days are locked.
- **Unlimited habits.** Add as many as you need. Reorder them with drag and drop, and swipe to delete.
- **Customisation.** Choose from 12 colours and 16 icons for each habit, and edit them any time.

### Goals that match real life

- **Every day**, for things you want to do daily
- **N times a week**, like "3× a week" for the gym
- **N times a month**, like "4× a month" for calling family

A week or month counts toward your streak when you reach your target in it, so one missed day doesn't break a habit you're still on track with.

### Visual progress

- **GitHub-style heatmap** on every habit card (last 26 weeks) and a full-year view (53 weeks) on the detail screen. Today is always at the right-hand edge.
- **Fast by design.** Each heatmap is drawn with a single SwiftUI `Canvas` rather than hundreds of individual views, so scrolling stays smooth even with many habits.

### Stats that keep you honest

For every habit:

- **Current streak** in days, weeks, or months depending on the goal
- **Best streak** you've ever had
- **Total** completions
- **Last 30 days** count

Your current streak isn't reset the moment a new day or week starts. You get until the end of the current period to keep it alive.

### Share your achievements as images

Open a habit, tap **Share**, and HabitGrid renders a clean card of your grid and stats.

- **Two formats:** Square (1080×1080) for feeds and chats, Story (1080×1920) for Instagram, WhatsApp and other story formats
- **Two themes:** dark and light, rendered independently of your phone's current appearance setting
- **Live preview** that updates as you change theme or format
- **Share anywhere** through the standard iOS share sheet (Instagram, X, WhatsApp, Telegram, Messages, Mail, AirDrop and more) or **Save to Photos**

### Privacy and simplicity

- No account, no login
- No ads, no analytics, no third-party SDKs
- Works fully offline
- All data is stored on-device with SwiftData

---

## Install (no App Store needed)

HabitGrid isn't on the App Store, but you can build and run it yourself in a few minutes.

**You need:** a Mac, [Xcode 15 or later](https://developer.apple.com/xcode/), and [Homebrew](https://brew.sh).

```bash
git clone https://github.com/<your-username>/HabitGrid.git
cd HabitGrid
brew install xcodegen
xcodegen                      # generates HabitGrid.xcodeproj from project.yml
open HabitGrid.xcodeproj
```

### Run in the simulator

Pick any iPhone simulator at the top of Xcode and press **Run** (⌘R).

### Run on your own iPhone (free)

1. In Xcode, select the **HabitGrid** target, then **Signing & Capabilities**.
2. Under **Team**, choose your Apple ID (add it in *Xcode → Settings → Accounts* if needed).
3. Change the **Bundle Identifier** to something unique, such as `com.yourname.habitgrid`.
4. Connect your iPhone, select it as the run destination, and press **Run**.
5. On the phone, go to *Settings → General → VPN & Device Management* and trust your developer profile.

> **Note:** apps installed with a free Apple ID expire after 7 days and need to be re-installed from Xcode. A paid Apple Developer account removes that limit.

---

## Tech stack

| | |
|---|---|
| Language | Swift 5.9 |
| UI | SwiftUI |
| Persistence | SwiftData (local only) |
| Drawing | SwiftUI `Canvas` for heatmaps, `ImageRenderer` for share cards |
| Project generation | [XcodeGen](https://github.com/yonaskolb/XcodeGen) |
| Minimum iOS | 17.0 |
| Dependencies | None |

## Project structure

```
HabitGrid/
├── project.yml                  # XcodeGen project definition
├── HabitGrid/
│   ├── HabitGridApp.swift       # App entry point and SwiftData container
│   ├── Models/
│   │   ├── Habit.swift          # Habit model, goals, toggle logic
│   │   └── Completion.swift     # One row per completed day
│   ├── Logic/
│   │   ├── HabitStats.swift     # Streak and stats calculation (pure, unit tested)
│   │   └── Palette.swift        # Colours, icons, hex helper
│   └── Views/
│       ├── HabitListView.swift  # Home screen
│       ├── HabitCardView.swift  # Card with check-in and heatmap
│       ├── HabitDetailView.swift# Year grid, stats, calendar backfill
│       ├── HabitEditView.swift  # Create / edit a habit
│       ├── HeatmapView.swift    # Canvas-based heatmap
│       ├── ShareCardView.swift  # The image that gets shared
│       └── ShareSheetView.swift # Share preview, theme/format, save
└── HabitGridTests/
    └── HabitStatsTests.swift    # Streak and goal tests
```

## Run the tests

```bash
xcodegen
xcodebuild test -scheme HabitGrid -destination 'platform=iOS Simulator,name=iPhone 16'
```

The tests cover daily streaks, streaks that survive until the end of the day, broken streaks, weekly goal streaks, and empty habits. CI runs the same build and tests on every push.

---

## Roadmap

- [ ] Home screen widgets with interactive check-ins
- [ ] Local reminders per habit
- [ ] Per-day notes
- [ ] Export and import (JSON / CSV)
- [ ] Habits you're quitting (track days avoided)
- [ ] Compact list and month overview layouts
- [ ] More share themes

Ideas and pull requests are welcome.

## Contributing

1. Fork the repo and create a branch: `git checkout -b feature/your-idea`
2. Make your change and add tests where it makes sense
3. Run the tests and open a pull request

Please keep the app **dependency-free, offline, and account-free**. That's the point of it.

## License

Released under the [MIT License](LICENSE).

---

<div align="center">

Built with SwiftUI by [Raaju Pahlowan](https://raajupahlowan.github.io/)

If HabitGrid helps you stay consistent, a star on the repo is much appreciated.

</div>
