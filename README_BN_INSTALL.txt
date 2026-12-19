LUDO QUEEN - Combined Starter Pack (Android + PHP Admin)

এই প্যাকেজে আছে:
- android_app/: Flutter Android source starter (local pass-and-play prototype)
- php_backend/: PHP + MySQL admin foundation, player/virtual coin admin page, announcements, basic API endpoints

গুরুত্বপূর্ণ সীমাবদ্ধতা:
এটি সম্পূর্ণ Ludo King সমমানের production game নয় এবং Play Store-ready APK/AAB নয়।
Online multiplayer matchmaking, realtime synchronized turns, private room codes, chat, account registration/login API, secure coin transaction ledger, anti-cheat, push notifications, full analytics এবং final tested game rules এখনও বাস্তবায়ন ও পরীক্ষা বাকি।
Virtual coins-এর cash value বা cash-out নেই; বাস্তব অর্থের betting/gambling নেই।

PHP hosting install:
1. php_backend-এর সব ফাইল আপনার domain-এর document root (যেমন htdocs) এ upload করুন।
2. php_backend/includes/config.php-এ hosting panel-এর database host/name/user/password বসান।
3. phpMyAdmin-এ সঠিক database নির্বাচন করে database.sql import করুন।
   CREATE DATABASE বা GRANT statements নেই; database আগে hosting panel থেকে তৈরি/নির্বাচিত থাকতে হবে।
4. https://YOUR-DOMAIN/setup_admin.php খুলে admin account তৈরি করুন।
5. সফল হলে setup_admin.php অবশ্যই delete করুন।
6. https://YOUR-DOMAIN/admin/login.php দিয়ে login করুন।
7. HTTPS ব্যবহার করুন। config.php public download করা যাচ্ছে কি না পরীক্ষা করুন; সম্ভব হলে document root-এর বাইরে রাখুন।

Android build:
Flutter SDK/Android build environment প্রয়োজন। কম্পিউটার না থাকলে GitHub + cloud build service ব্যবহার করা যেতে পারে, তবে GitHub Actions workflow ও signing secrets আলাদাভাবে সেটআপ করতে হবে।
Project folder-এ:
flutter pub get
flutter run
flutter build appbundle --release

Security:
- config.php-তে আসল credentials বসানোর পর ফাইল কাউকে পাঠাবেন না।
- Admin password অন্তত 12 characters ব্যবহার করুন।
- Hosting provider যদি PHP/PDO MySQL support না করে, এই backend চলবে না।
- Free hosting provider-এর resource/connection limits থাকতে পারে।
- কোনো user account/coin API public করার আগে authentication, rate limiting, ownership checks ও transaction ledger যোগ করা জরুরি।

Branding:
LUDO QUEEN নিজস্ব নাম ও UI হিসেবে তৈরি করুন। অন্য গেমের নাম, লোগো, artwork বা exact proprietary UI কপি করবেন না।
