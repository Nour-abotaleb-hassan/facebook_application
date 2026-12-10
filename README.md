# facebook_application

A new Flutter project inspired by the supplied Facebook mobile UI design.

## Getting Started

This project is a starting point for a Flutter application, with login, account creation, password recovery, and a social feed.

To run the app:

1. Install Flutter and Android Studio.
2. Open this folder in Android Studio.
3. Run `flutter pub get` in the project terminal.
4. Start an Android emulator or connect an Android device.
5. Run the project with Android Studio or `flutter run`.

The login and account forms validate their input. The home feed supports local post creation, likes, bookmarks, sharing, story selection, and search. The demo does not connect to a real authentication service or backend.

## Project Structure

- `lib/core/` contains shared colors, assets, labels, navigation, theme, validators, and widgets.
- `lib/models/` contains the feed and story data.
- `lib/ui/auth/` contains login, account creation, and password recovery.
- `lib/ui/home/` contains the feed and reusable feed components.
- `lib/ui/splash/` contains the opening screen.
- `assets/` contains the supplied photos, icons, and Inter fonts used by the app.

## Flutter Resources

- [Learn Flutter](https://docs.flutter.dev/)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/cookbook)
- [Flutter online documentation](https://docs.flutter.dev/)
