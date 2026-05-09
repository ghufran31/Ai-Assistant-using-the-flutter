# Chat Application

An AI-powered chat assistant built with Flutter and Gemini API integration.

## Overview

This project is a mobile chat application that connects users with an AI assistant. It includes authentication, persistent user preferences, and a clean, responsive UI built using Flutter.

## Key Features

- AI chat interactions powered by Gemini API
- User authentication flow
- Persistent session and settings using shared preferences
- Modular architecture with providers, services, models, and widgets
- Multi-platform support for Android, iOS, web, macOS, Windows, and Linux
- Custom app icons using `flutter_launcher_icons`

## Tech Stack

- Flutter
- Dart
- Provider for state management
- Supabase Flutter for backend/auth support
- Shared Preferences for local storage
- HTTP client for network requests
- Google Fonts for typography

## Project Structure

- `lib/main.dart` — App entry point
- `lib/core/` — Constants and theme configuration
- `lib/models/` — Data models for chat and user info
- `lib/providers/` — State management providers
- `lib/screens/` — Application screens and navigation flow
- `lib/services/` — API and business logic services
- `lib/widgets/` — Reusable UI components

## Setup

1. Install Flutter:
   - https://docs.flutter.dev/get-started/install
2. Open the project folder in your IDE.
3. Fetch dependencies:

```bash
flutter pub get
```

## Running the App

- Android:

```bash
flutter run -d android
```

- iOS:

```bash
flutter run -d ios
```

- Web:

```bash
flutter run -d chrome
```

## Notes

- The project is configured with `publish_to: 'none'` in `pubspec.yaml`.
- App launcher icons are configured through `flutter_launcher_icons`.
- Add your Gemini API key and any required backend settings before pushing to GitHub.

## License

This repository is ready to publish on GitHub. Feel free to add a license file if you want to make the terms explicit.
