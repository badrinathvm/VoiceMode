# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

VoiceMode is an iOS application built with SwiftUI featuring animated visual components with gradient effects.

## Architecture

### Core Components

- **VoiceModeApp.swift**: Main app entry point using SwiftUI's `@main` attribute
- **ContentView.swift**: Root view that displays the main UI with a white background and the breathing circle component
- **BreathingCircleView.swift**: Animated circle component with:
  - Initial breathing animation (scales from 0.8 to 1.0 over 2 seconds)
  - Continuous rotating angular gradient (blue → cyan → green → cyan → blue)
  - Randomized rotation speed (2-5 seconds) and direction (clockwise/anti-clockwise)
  - 250x250 frame with 15pt stroke width

## Building and Running

### Build the project
```bash
# Open in Xcode
open VoiceMode.xcodeproj

# Build from command line (if needed)
xcodebuild -project VoiceMode.xcodeproj -scheme VoiceMode build
```

### Run the app
- Open the project in Xcode and press Cmd+R
- Or use the Run button in Xcode

### Testing
- Unit tests: `VoiceModeTests/VoiceModeTests.swift`
- UI tests: `VoiceModeUITests/VoiceModeUITests.swift`

Run tests with Cmd+U in Xcode or:
```bash
xcodebuild test -project VoiceMode.xcodeproj -scheme VoiceMode
```

## Animation Behavior

The BreathingCircleView implements a two-phase animation:
1. **Phase 1 (0-2s)**: Single breathing effect - circle expands from 80% to 100% scale
2. **Phase 2 (2s+)**: Continuous gradient rotation with randomized speed and direction

The gradient rotation randomization occurs once on view appearance and continues indefinitely.
