````md id="d2o7af"
# Google Maps Assessment

A modern Flutter location tracking application built with clean architecture, Provider state management, and OpenStreetMap integration.

---

## Features

- Live current location detection
- GPS permission handling
- Interactive OpenStreetMap view
- Modern and user-friendly UI
- Provider state management
- Clean Architecture pattern
- Error handling and retry support
- Latitude & longitude display
- No Google Maps API required

---

## Tech Stack

- Flutter
- Provider
- Flutter Map
- OpenStreetMap
- Geolocator

---

## Project Structure

```bash
lib/
│
├── core/
│   ├── constants/
│   └── utils/
│
├── data/
│   ├── repositories/
│   └── services/
│
├── domain/
│   └── repositories/
│
├── presentation/
│   ├── providers/
│   ├── screens/
│   └── widgets/
│
└── main.dart
```

---

## Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter

  provider: ^6.1.2
  flutter_map: ^7.0.2
  latlong2: ^0.10.1
  geolocator: ^13.0.4
```

---

## Android Permissions

Add the following permissions inside:

`android/app/src/main/AndroidManifest.xml`

```xml
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION"/>
```

---

## Installation

Clone the repository:

```bash
git clone <your_repo_link>
```

Go to the project directory:

```bash
cd google_maps_assessment
```

Install dependencies:

```bash
flutter pub get
```

Run the application:

```bash
flutter run
```

---

## How It Works

1. App requests location permission
2. User allows GPS access
3. Current location is fetched
4. OpenStreetMap displays the live map
5. Current marker position is shown
6. Coordinates are displayed in the UI

---

## Note

This project uses OpenStreetMap as a free map service.  
Some locations may not display detailed address information because free map services may have limited location data.

---

## Screens Included

- Loading Screen
- Error Screen
- Live Map Screen
- Location Information Card

---

## Architecture

This project follows a simplified Clean Architecture pattern:

- Presentation Layer
- Domain Layer
- Data Layer
- Service Layer

This structure improves:
- Scalability
- Maintainability
- Code readability
- State separation

---

## State Management

Provider is used for:
- Location state handling
- Loading states
- Error handling
- UI updates

---

## Future Improvements

- Dark mode support
- Live location tracking
- Search functionality
- Route navigation
- Save favorite places

---

## Developed With Flutter

Made using Flutter and OpenStreetMap for lightweight and API-free location services.
````
