# MPH Academy — Phase 1 Flutter prototype

Premium, English-language, offline-first Android learning application concept for Public Health postgraduate students.

## Current prototype features
- Premium navy/teal Material 3 visual foundation
- Home dashboard
- Provisional UMST Public and Tropical Health curriculum list
- Subject detail screens
- One interactive demonstration MCQ with feedback
- Learning library placeholder
- Bottom navigation

## Important academic status
The course list is transcribed from UMST's publicly available 2021 Postgraduate Prospectus (Public and Tropical Health, taught courses). It is a historical published structure and must not be represented as the current approved curriculum until UMST confirms it. Supplementary topics should be clearly labelled as supplementary rather than official UMST modules.

## Run locally
1. Install Flutter SDK and Android Studio.
2. Unzip this project.
3. From this folder run `flutter pub get`.
4. Run `flutter run` on an Android emulator or connected device.
5. Build a test APK with `flutter build apk --debug`.

A release APK requires Android signing configuration and testing. This source package is a prototype scaffold, not a compiled APK.

## Next engineering milestones
1. Confirm curriculum provenance and versioning.
2. Define content schema and admin workflow.
3. Add SQLite persistence and offline download management.
4. Add authentication and cloud sync (Supabase/PostgreSQL).
5. Add reviewed lectures, video assets, question bank, analytics and accessibility testing.

## Suggested content hierarchy
Programme → Semester → Subject → Unit → Lecture → Learning assets → Quiz → References.

Each content item should store: stable ID, title, subject ID, content type, version, author/reviewer, source references, license/permission, publication status, and updated timestamp.

## Build the APK without installing anything (GitHub Actions)
1. Create a free GitHub account and a new empty repository.
2. Upload all files from this folder (including the hidden `.github` folder) to the repository's `main` branch.
3. Open the repository's **Actions** tab → **Build Android APK** → wait about 5–8 minutes.
4. Open the finished run and download the **MPH-Academy-APK** artifact (a zip containing `app-release.apk`).
5. Copy the APK to your Android phone, allow "install unknown apps", and install.

Note: this APK is signed with Flutter's default key, which is fine for testing and sharing but not for Google Play. Play Store needs your own signing key.
