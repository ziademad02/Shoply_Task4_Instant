# Shoply

## Run
Open a terminal inside this folder:

```bash
flutter create .     # generates android / ios folders, keeps your files
flutter pub get
flutter run
```

## Android internet permission (needed for the release APK)
In `android/app/src/main/AndroidManifest.xml`, add this line above `<application`:

```xml
<uses-permission android:name="android.permission.INTERNET"/>
```

## Structure
```
lib/
├── main.dart
├── core/        constants and theme
├── models/      ProductModel
├── services/    ApiService
├── screens/     products and details screens
└── widgets/     common, products, details
```
