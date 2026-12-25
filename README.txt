AI Caption Master — Starter Project

WHAT THIS IS
This is the first UI stage: a bilingual (Bangla + English) home screen and a placeholder New Project page.
AI speech recognition, video importing, caption timing, emoji automation, sound effects and MP4 export are NOT implemented yet.

RUN ON A COMPUTER
1. Install Flutter SDK and Android Studio.
2. Open Terminal / Command Prompt.
3. Run: flutter create ai_caption_master
4. Replace the generated pubspec.yaml with this package's pubspec.yaml.
5. Replace lib/main.dart with this package's lib/main.dart.
6. In the project folder run: flutter pub get
7. Connect an Android phone with USB debugging enabled, or start an Android emulator.
8. Run: flutter run

BUILD APK
Run: flutter build apk --release
The APK is usually created at:
build/app/outputs/flutter-apk/app-release.apk

IMPORTANT
A PDF is a document, not an app installer. Do not extract/install the PDF.
Extract the ZIP project folder first. You need a computer with Flutter/Android Studio to build the APK.
