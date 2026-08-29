# BaristaFlow

A pour-over coffee brewing companion for iOS. Track your beans, time your brews, journal every cup, and review insights to dial in your recipe.

## Features

- Brew timer for tracking extraction
- Coffee bean inventory management
- Brew journal with per-entry records
- Insights view for reviewing brewing history
- Haptic feedback during brew timing
- Settings for personalization

## Tech Stack

SwiftUI · Swift 6 · iOS 17+ · XcodeGen

## Getting Started

```bash
xcodegen generate
xcodebuild -project BaristaFlow.xcodeproj -scheme BaristaFlow \
  -destination 'platform=iOS Simulator,name=iPhone 17 Pro' build
```

Run tests:

```bash
xcodebuild -project BaristaFlow.xcodeproj -scheme BaristaFlow \
  -destination 'platform=iOS Simulator,name=iPhone 17 Pro' test
```
