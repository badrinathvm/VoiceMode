# VoiceMode

An iOS voice interaction app built with SwiftUI featuring animated visual feedback and real-time speech recognition.

## Features

- **Animated Breathing Circle**: Visual feedback with rotating gradient (blue → cyan → green)
  - Initial breathing animation (expands from 80% to 100%)
  - Continuous gradient rotation with randomized speed and direction
- **Voice Recognition**: Real-time speech-to-text using Apple's Speech framework
  - Automatic silence detection (3-second pause)
  - Text-to-speech playback of recognized text
- **Interactive Controls**:
  - Microphone toggle button with mute/unmute states
  - Close button

## Requirements

- iOS 15.0+
- Xcode 14.0+
- Swift 5.0+

## Permissions

The app requires the following permissions:
- **Microphone Access**: To record user voice input
- **Speech Recognition**: To convert speech to text

These permissions are requested automatically on first launch.

## Getting Started

1. Clone the repository
2. Open `VoiceMode.xcodeproj` in Xcode
3. Build and run the project (Cmd+R)

## Architecture

### Core Components

- **VoiceModeApp.swift**: Main app entry point
- **ContentView.swift**: Root view with UI layout and controls
- **BreathingCircleView.swift**: Animated circle with gradient rotation
- **VoiceRecognitionManager.swift**: Handles speech recognition and text-to-speech
  - Uses `AVSpeechRecognizer` for voice recognition
  - Uses `AVSpeechSynthesizer` for voice output
  - Implements 3-second silence detection for automatic response

## How It Works

1. App launches with breathing animation
2. Voice recognition starts automatically after permission grant
3. User speaks and the app listens continuously
4. After 3 seconds of silence, the app responds by speaking back the recognized text
5. Recording automatically restarts after response

## Project Structure

```
VoiceMode/
├── VoiceModeApp.swift
├── ContentView.swift
├── BreathingCircleView.swift
├── VoiceRecognitionManager.swift
└── Assets.xcassets/
```

## License

MIT
