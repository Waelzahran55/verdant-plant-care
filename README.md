# Verdant

A small plant-care app built with Flutter.

Every plant keeps its own watering rhythm. The home screen says who needs water
today, and one tap resets that plant's countdown. The idea is deliberately small
so most of the work goes into the layout, the theme and the states rather than
into features.

## Screens

- **Splash** - shows the mark, then routes by state: signed in to the garden,
  onboarded to sign in, first launch to onboarding.
- **Onboarding** - three slides with page dots and a Skip button, shown once.
- **Login** - email and password with validation and a loading state.
- **Sign up** - name, email, password and confirm password, all validated.
- **Home** - greeting, a summary card with how many plants need water and which
  one is next, filters (All / Needs water / Happy), the plant list, and a water
  button on each card.
- **Plant detail** - the extra screen: big header, watering status and progress,
  room, light, watering cycle, next date, care notes and "Mark as watered".
- **Settings** - account, sign out, theme (system / light / dark), reset garden
  and an about dialog.

## Screenshots

| | |
|---|---|
| ![Onboarding](screenshots/02-onboarding.png) | ![Home](screenshots/05-home.png) |
| Onboarding | Home |
| ![Plant detail](screenshots/06-plant-detail.png) | ![Settings](screenshots/07-settings.png) |
| Plant detail | Settings |
| ![Login](screenshots/03-login.png) | ![Sign up](screenshots/04-sign-up.png) |
| Login | Sign up |
| ![Splash](screenshots/01-splash.png) | ![Home in dark mode](screenshots/08-home-dark.png) |
| Splash | Home in dark mode |

## Project structure

```
lib/
  main.dart      entry point, loads the saved session then runs the app
  app.dart       MaterialApp and theme mode
  core/          theme, AppState + AppScope, validators, formatting, shared widgets
  data/          Plant model, PlantRepository (in memory), SessionService
  features/      one folder per screen
```

State is plain Flutter: a single `AppState` (a `ChangeNotifier`) provided through
`AppScope` (an `InheritedNotifier`). Screens call methods on it, it notifies, and
the dependants rebuild. It is done this way instead of adding a state package so
the data flow stays readable.

The only dependency besides Flutter is `shared_preferences`, used to keep the
session and the onboarding flag.

## Running it

```
flutter pub get
flutter run
```

Needs Flutter 3.24 or newer. The Android, iOS and web folders are included, so
`flutter run -d chrome` works as well.

The Android build uses Gradle 9.5 and the Android Gradle plugin 9.3.1, which
need JDK 17 or newer (JDK 25 works). If your Flutter is older than those
versions, point Flutter at Android Studio's bundled JDK instead:

```
flutter config --jdk-dir "C:\Program Files\Android\Android Studio\jbr"
```

To build a release APK:

```
flutter build apk --release
```

The file lands in `build/app/outputs/flutter-apk/app-release.apk`.

## Notes

- There is no backend. Sign in and sign up are local: any valid email and a
  password of six characters or more works, and the sign-in screen says so.
- The garden is in memory, so it goes back to the sample plants when the app
  restarts. The session and the theme choice are kept on the device.
- No image files: the icons are Material and the gradients are drawn in code.
- No notifications or background scheduling, and no add or delete plant screen.
