# Very Good Coffee App

A Flutter application that lets users discover random coffee images from the free [Coffee API](https://coffee.alexflipnote.dev) and save their favorites for offline viewing.

---

## Features

- **Discover Coffee** – Fetch a random coffee image from the API.
- **New Coffee** – Skip to the next random coffee.
- **Save Favorites** – Store coffee images locally for offline access.
- **Favorites Gallery** – View your saved coffees even without internet.
- **Loading & Error States** – Smooth UI with clear feedback.
- **Offline Support** – Saved favorites remain accessible anytime.

---

## Dependencies

- **[Dio](https://pub.dev/packages/dio)** – Networking & file downloads
- **[flutter_bloc](https://pub.dev/packages/flutter_bloc)** – State management
- **[Hive](https://pub.dev/packages/hive)** – Local storage for favorites
- **[cached_network_image](https://pub.dev/packages/cached_network_image)** – Image caching
- **[mocktail](https://pub.dev/packages/mocktail)** & **[bloc_test](https://pub.dev/packages/bloc_test)** – Unit & widget testing

---

## Installation

### 1. Clone the repo
```bash
git clone https://github.com/dev-mattbrown/very_good_coffee_app.git
cd very_good_coffee_app
```

### 2. Install dependencies
```bash
flutter pub get
```

### 3. Generate Hive adapters
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

---

## Running the App

Run on **Android** or **iOS** (Web/Desktop not supported):

```bash
flutter run
```

Select your connected device or simulator when prompted.

---

## Running Tests

Unit and widget tests are included for:
- `CoffeeApiClient`
- `DiscoverPage` UI states
- `FavoritesCubit` logic

Run all tests:
```bash
flutter test
```

Run a specific test:
```bash
flutter test test/presentation/discover_page_test.dart
```
