LUDO QUEEN Android Flutter Starter

এটি Android-এর জন্য Flutter source project। এটি আগের PHP ওয়েব ডেমো নয়।

বর্তমান সংস্করণে:
- Colorful original home screen
- 2/3/4 player pass-and-play local game prototype
- Dice roll, token home থেকে বের করা, route movement, capture, exact finish এবং win check-এর প্রাথমিক implementation
- Virtual coin-এর জন্য UI notice (কোনো cash value বা cash-out নেই)

গুরুত্বপূর্ণ:
- Online multiplayer, server matchmaking, chat, persistent account, real leaderboard, admin API integration এবং production-grade Ludo rules এখনও যুক্ত হয়নি।
- Board rules ও route geometry-কে QA/test করে পূর্ণাঙ্গ করার প্রয়োজন আছে। এটি Play Store-ready final build নয়।

Build করার জন্য:
1. কম্পিউটারে Flutter SDK এবং Android Studio install করো।
2. এই folder-এ terminal খুলে চালাও:
   flutter pub get
   flutter run
3. Android APK:
   flutter build apk --release
   ফাইল: build/app/outputs/flutter-apk/app-release.apk

Play Store-এর জন্য:
- package name নিজের unique ID-তে পরিবর্তন
- app icon, privacy policy, content rating, signing key ও Android App Bundle (.aab) দরকার।
- Play Store release-এর আগে device testing, crash testing এবং complete game rules verification দরকার।

আগের PHP hosting:
- এটি Android app-এর source code; htdocs-এ upload করলে Android app হবে না।
- পরবর্তী ধাপে PHP API ও admin backend-এর সঙ্গে account/coin/game services integrate করতে হবে।
