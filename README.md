# Tip Splitter

A bill-splitting app built with Flutter. Split a restaurant bill either by what each person ordered or equally, with tax and tip shared fairly.

**Live demo:** https://YOUR-SITE-NAME.netlify.app

## Screenshots

| Landing | By amount | Split equally | Review |
|---|---|---|---|
| ![Landing](screenshots/landing.png) | ![By amount](screenshots/by-amount.png) | ![Split equally](screenshots/equally.png) | ![Review](screenshots/review.png) |

## Features

- Two modes: split **by amount** (each person's own subtotal) or **equally**
- Tax and tip are shared in proportion to what each person had
- Tip presets (0, 5, 10, 15, 20%) plus a custom value
- Option to round each share up to a whole dollar
- Live total and a collapsible per-person breakdown
- Review screen with a copyable summary to paste into chat
- Reset with confirmation, splash screen and landing page

## Tech

- Flutter and Dart
- Calculation logic kept separate from the UI (`lib/logic`) and unit tested
- UI broken into small reusable widgets (`lib/widgets`)
- Deployed as a web app on Netlify

## Project structure

```
lib/
  logic/      split calculation
  models/     Person, SplitMode
  screens/    splash, landing, home, review
  widgets/    reusable cards and inputs
  theme/      colours
```

## Run locally

```
flutter pub get
flutter run -d chrome
```

## Run the tests

```
flutter test
```

## Ideas for next steps

- Save split history
- Per-item splitting
- Multiple currencies