Expense Tracker — مصروفي اليومي

A bilingual (Arabic / English) Flutter app for tracking daily expenses, with a monthly budget, summaries, search, dark mode and a PIN lock. All data stays on the device.

Features
Daily tracking: add, edit and delete expenses in five categories (Food, Transport, Shopping, Bills, Other), with today's total at a glance.
Monthly budget: a progress bar that turns orange at 80% and red when exceeded, plus an alert when you cross either line.
Summary: last 7 days or the current month, with a daily bar chart and a per-category breakdown.
Search & history: find any past expense by description or category and filter by category.
Arabic / English: switch at any time; the layout flips between RTL and LTR and the choice is remembered.
Dark mode with a matching background.
PIN lock: a 4-digit PIN opens the app and can be changed from the profile. "Forgot PIN" resets the app data.
Profile: name, email and phone with inline validation and unsaved-changes protection.
CSV export: copies all expenses to the clipboard as CSV.
Tech

Flutter (Dart) and shared_preferences for local storage. No backend and no account required.

Getting started
bash
flutter pub get
flutter run -d chrome # or pick an emulator / connected device

Build an Android APK:

bash
flutter build apk --release

The file is created at build/app/outputs/flutter-apk/app-release.apk.

Project structure

The app currently lives in a single file, lib/main.dart, with these screens: Welcome, PIN Lock, Home, Summary, Search and Profile.

Privacy and limitations
Data is stored on the device without encryption. The PIN is a convenience lock, not strong security.
There is no cloud sync yet.
Roadmap
Edit and delete from the search screen
Recurring expenses
CSV import
Account sign-in with cloud sync
ملخص بالعربية

تطبيق ثنائي اللغة لتتبّع المصروفات اليومية، فيه ميزانية شهرية وملخصات أسبوعية وشهرية وبحث في السجل ووضع داكن وقفل برمز PIN. تُحفظ البيانات على جهازك فقط.
