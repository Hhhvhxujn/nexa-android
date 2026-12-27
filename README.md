# NEXA — Android prototype 0.2

An Arabic RTL Flutter prototype with:
- Premium navy/teal brand direction.
- Home dashboard and four initial service entry points.
- Chat interface with local demo replies.
- Activity and account placeholders.

## Run
1. Install Flutter SDK and Android Studio.
2. Run `flutter create --platforms=android nexa` in a terminal.
3. Replace the generated `lib/main.dart` and `pubspec.yaml` with the files in this package.
4. Run `flutter pub get`.
5. Run `flutter run`.

## Build a debug APK
Run `flutter build apk --debug`.
Output: `build/app/outputs/flutter-apk/app-debug.apk`

## Current limitations
This is a UI/interaction prototype. Replies are local demo text; it is NOT connected to a live AI model, OCR, document storage, or government systems.
To add real AI, create a secure backend and keep provider API keys on the server, never inside the Android app. Add upload handling and privacy/consent controls before accepting real personal documents.
