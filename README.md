# Rodja App

![Flutter](https://img.shields.io/badge/Flutter-3.38.5-blue)
![Dart](https://img.shields.io/badge/Dart-3.10.x-0175C2)
![Platforms](https://img.shields.io/badge/Platforms-Android%20%7C%20iOS%20%7C%20Web%20%7C%20Desktop-0A7EA4)
![Status](https://img.shields.io/badge/Status-Active-success)

Rodja App is a cross-platform Flutter application that provides convenient access to Radio Rodja and Rodja TV.
It combines live audio streaming, TV playback, and relay frequency information in a single, clean user experience optimized for mobile and web.

Repository: https://github.com/CreatorB/flutter_rodja

Supported platforms: Android, iOS, Web, macOS, Windows, Linux

## Features

- Home screen with featured content and quick navigation cards
- Live radio audio streaming (high and low quality)
- Frequency list for Rodja and relay stations
- Rodja TV playback with embedded web player support
- Fallback to external browser when embedding is blocked
- Build-time environment configuration using --dart-define

## Tech Stack

- Flutter (managed with FVM)
- Dart
- webview_flutter
- audioplayers
- url_launcher
- carousel_slider

## Prerequisites

| Tool | Recommended Version |
|---|---|
| FVM | 3.x |
| Flutter SDK | 3.38.5 (pinned in .fvmrc) |
| Dart SDK | 3.10.x |

Install FVM:

```bash
dart pub global activate fvm
```

Install the pinned Flutter SDK and verify setup:

```bash
fvm install
fvm flutter doctor
```

## Quick Start

SSH clone:

```bash
git clone git@github.com:CreatorB/flutter_rodja.git
cd flutter_rodja
```

HTTPS clone:

```bash
git clone https://github.com/CreatorB/flutter_rodja.git
cd flutter_rodja
```

Run locally:

```bash
fvm install
fvm flutter pub get
fvm flutter run -d chrome
```

Run on a specific device:

```bash
fvm flutter devices
fvm flutter run -d <device-id>
```

## Environment Variables

This project uses build-time defines only. No runtime .env file is required.

| Key | Description | Default |
|---|---|---|
| APP_ENV | Environment selector | prod |
| RODJA_TV_LIVE_URL | TV live URL | https://rodja.tv/live/ |
| RODJA_STREAM_HIGH_URL | Main radio stream (high) | https://radioislamindonesia.com/rodja.mp3 |
| RODJA_STREAM_LOW_URL | Main radio stream (low) | https://radioislamindonesia.com/rodja-low.mp3 |
| RODJA_STREAM_INTL_HIGH_URL | International stream (high) | https://live2.radiorodja.com/rodja.mp3 |
| RODJA_STREAM_INTL_LOW_URL | International stream (low) | https://live2.radiorodja.com/rodja-low.mp3 |

Example:

```bash
fvm flutter run -d chrome --dart-define=APP_ENV=dev
```

## Build Commands

Web release:

```bash
fvm flutter build web --release --dart-define=APP_ENV=prod
```

Android release APK:

```bash
fvm flutter build apk --release --dart-define=APP_ENV=prod
```

Android release App Bundle:

```bash
fvm flutter build appbundle --release --dart-define=APP_ENV=prod
```

iOS release:

```bash
fvm flutter build ios --release --dart-define=APP_ENV=prod
```

## Deploying Web Build

1. Build web output:

```bash
fvm flutter build web --release --dart-define=APP_ENV=prod
```

2. Upload the contents of build/web/ to your hosting document root.
3. Ensure SPA rewrite is enabled so all routes resolve to index.html.
4. If using Cloudflare, purge cache after deployment.

## Repository Structure

```text
lib/
  main.dart
  src/
    constants/
    models/
    services/
    ui/
test/
android/
ios/
web/
windows/
macos/
linux/
```

## Contributing

1. Fork the repository
2. Create a feature branch
3. Run checks before opening a pull request:

```bash
fvm flutter analyze
fvm flutter test
```

## Security

- Do not commit credentials, keystore files, or private keys.
- Use temporary or non-sensitive endpoints for local testing.

## License

This project is licensed under the MIT License.
See the LICENSE file for details.

Disclaimer: Rodja TV and Radio Rodja are properties of their respective owners. This project is an unofficial third-party client.

