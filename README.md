<div align="center">

# 🕌 Rahlet Umrah

### Digital Marketplace for Hajj & Umrah Services

**Flutter · BLoC · Clean Architecture**

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![BLoC](https://img.shields.io/badge/BLoC-9.1.1-blueviolet?style=for-the-badge)
![Version](https://img.shields.io/badge/Version-1.0.0-green?style=for-the-badge)
![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS-lightgrey?style=for-the-badge)

</div>

---

## 📖 Overview

**Rahlet Umrah** is a cross-platform mobile application (Android & iOS) that serves as a digital marketplace connecting pilgrims with trusted Hajj & Umrah service providers (vendors). Users can browse packages, make bookings, and manage their pilgrimage journey — all in one place.

Vendors can manage their packages, handle incoming bookings, assign team roles, and track booking progress through a dedicated vendor dashboard.

---

## ✨ Key Features

| Feature                    | Description                                              |
| -------------------------- | -------------------------------------------------------- |
| 🔐 **OTP Authentication**  | Phone-based registration & login with OTP verification   |
| 🏠 **Package Discovery**   | Browse, search, and filter Hajj & Umrah packages         |
| 🔍 **Advanced Search**     | Filter by type, price, date, accommodation level, rating |
| 📦 **Package Details**     | Full itinerary, vendor info, availability, and reviews   |
| 📅 **Booking Flow**        | Multi-step booking with contact info sharing             |
| 💳 **Payment Integration** | Stripe — credit/debit card, Apple Pay, Google Pay        |
| 💼 **User Dashboard**      | Track bookings, manage profile, view history             |
| 🔔 **Push Notifications**  | Real-time updates via Firebase Cloud Messaging           |
| ⭐ **Reviews & Ratings**   | Post-trip reviews and ratings                            |
| 🏪 **Vendor Dashboard**    | Manage packages, bookings, and team roles                |
| 🌐 **Offline Support**     | Cached data with Hive for offline browsing               |
| 🌍 **Localization**        | Full Arabic & English support with RTL layout            |

---

## 🏗️ Architecture

This project follows **Clean Architecture** principles, organized into three layers per feature:

```
┌──────────────────────────────────────────────────┐
│             Presentation Layer                   │
│  Screens · Widgets · BLoC · States · Events      │
├──────────────────────────────────────────────────┤
│               Domain Layer                       │
│      Entities · Use Cases · Repo Contracts       │
├──────────────────────────────────────────────────┤
│                Data Layer                        │
│   Models · Data Sources · Repository Impl        │
│   Remote (Retrofit + Dio) · Local (Hive)         │
└──────────────────────────────────────────────────┘
```

### BLoC Data Flow

```
Screen/Widget  ──[Event]──►  BLoC  ──►  Use Case  ──►  Repository  ──►  Data Source
                               │                                              │
                           [State]                                   API / Local Cache
                               │
                           UI Rebuilds
```

---

## 🗂️ Project Structure

```
lib/
├── main.dart
├── rehlet_umrah.dart              # App root — MaterialApp, BlocProviders, Router
│
├── core/                          # Shared infrastructure across all features
│   ├── base/                      # Base BLoC, State, Event, Builders
│   ├── di/                        # GetIt dependency injection container
│   ├── handler/                   # Error & fetch handlers
│   ├── helpers/                   # Extensions, validators, utilities
│   ├── networking/                # Dio factory, interceptors, API constants
│   ├── resources/                 # Theme, colors, fonts, strings, assets
│   ├── routing/                   # App router & named routes
│   └── widget/                   # Shared/reusable widgets
│
└── features/                      # Feature modules (Clean Architecture)
    ├── auth/                      # Phone OTP authentication
    ├── home/                      # Home screen & package discovery
    ├── package_details/           # Package details, favorites
    ├── booking/                   # Multi-step booking flow
    ├── payment/                   # Payment processing
    ├── profile/                   # User dashboard & profile
    ├── notifications/             # In-app & push notifications
    ├── reviews/                   # Reviews & ratings
    ├── vendor_dashboard/          # Vendor management dashboard
    └── search/                    # Search & advanced filtering
```

Each feature follows this internal structure:

```
feature/
├── data/
│   ├── models/          # JSON-serializable models (json_serializable)
│   ├── data_sources/    # Remote (Retrofit) & local (Hive) data sources
│   └── repos/           # Repository implementation
├── domain/
│   ├── entities/        # Pure Dart entities
│   ├── repos/           # Abstract repository contracts
│   └── use_cases/       # Business logic use cases
└── presentation/
    ├── bloc/            # BLoC + Events + States (freezed)
    ├── screens/         # Full-page screens
    └── widgets/         # Feature-specific widgets
```

---

## 📦 Tech Stack & Packages

| Category                 | Package                                 | Version          |
| ------------------------ | --------------------------------------- | ---------------- |
| **State Management**     | `flutter_bloc`                          | ^9.1.1           |
| **Code Generation**      | `freezed` + `freezed_annotation`        | ^3.1.0           |
| **Dependency Injection** | `get_it`                                | ^8.0.3           |
| **Networking**           | `dio` + `retrofit`                      | ^5.9.0 / ^4.9.2  |
| **Serialization**        | `json_serializable` + `json_annotation` | ^6.9.5 / ^4.9.0  |
| **Secure Storage**       | `flutter_secure_storage`                | ^9.2.4           |
| **Local Cache**          | `hive` + `hive_flutter`                 | ^2.2.3           |
| **Localization**         | `flutter_localizations` + `intl`        | ^0.20.2          |
| **Responsive UI**        | `flutter_screenutil`                    | ^5.9.3           |
| **Image Loading**        | `cached_network_image`                  | ^3.4.1           |
| **SVG Support**          | `flutter_svg`                           | ^2.2.0           |
| **Shimmer Loading**      | `shimmer`                               | ^3.0.0           |
| **Pagination**           | `infinite_scroll_pagination`            | ^5.1.1           |
| **Connectivity**         | `flutter_offline`                       | ^5.0.0           |
| **Location**             | `geolocator` + `geocoding`              | ^14.0.2 / ^4.0.0 |
| **Splash Screen**        | `flutter_native_splash`                 | ^2.4.6           |
| **Animations**           | `animations`                            | 2.1.1            |
| **URL Launcher**         | `url_launcher`                          | ^6.2.0           |
| **Logging**              | `pretty_dio_logger`                     | ^1.4.0           |

---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK `^3.11.0` (beta channel)
- Dart SDK `^3.11.0`
- Android Studio / Xcode
- A running instance of the [Rahlet Umrah API](https://api.rahletumrah.com/v1)

### 1. Clone the repository

```bash
git clone https://github.com/your-org/rehlet_umrah.git
cd rehlet_umrah
```

### 2. Install dependencies

```bash
flutter pub get
```

### 3. Run code generation

```bash
dart run build_runner build --delete-conflicting-outputs
```

### 4. Configure environment

Create a `.env` file or update `lib/core/resources/constant.dart`:

```dart
// Base API URL
static const String baseUrl = 'https://api.rahletumrah.com/v1';

// Firebase (add google-services.json & GoogleService-Info.plist)
```

### 5. Run the app

```bash
# Debug mode
flutter run

# Release mode
flutter run --release
```

---

## 🧪 Running Tests

```bash
# Run all tests
flutter test

# Run with coverage
flutter test --coverage

# Run a specific test file
flutter test test/features/auth/presentation/auth_bloc_test.dart
```

---

## 🔄 Development Workflow

### Generate Freezed & JSON models

```bash
dart run build_runner build --delete-conflicting-outputs
```

### Watch mode (auto-rebuild on save)

```bash
dart run build_runner watch --delete-conflicting-outputs
```

### Analyze code

```bash
flutter analyze
```

### Regenerate localization files

```bash
flutter gen-l10n
```

---

## 📱 Supported Platforms

| Platform | Status                |
| -------- | --------------------- |
| Android  | ✅ Supported          |
| iOS      | ✅ Supported          |
| Web      | ⚠️ Not primary target |
| Desktop  | ⚠️ Not primary target |

---

## 📋 Development Phases

| Phase | Feature                          | Status         |
| ----- | -------------------------------- | -------------- |
| 1     | Project Foundation & Core Layer  | 🟡 In Progress |
| 2     | Authentication (OTP)             | 🔲 Pending     |
| 3     | Home & Package Discovery         | 🔲 Pending     |
| 4     | Package Details & Favorites      | 🔲 Pending     |
| 5     | Booking Flow                     | 🔲 Pending     |
| 6     | Payment (Stripe)                 | 🔲 Pending     |
| 7     | User Dashboard & Profile         | 🔲 Pending     |
| 8     | Push Notifications (FCM)         | 🔲 Pending     |
| 9     | Reviews & Ratings                | 🔲 Pending     |
| 10    | Vendor Dashboard & Booking Roles | 🔲 Pending     |
| 11    | Search & Filtering               | 🔲 Pending     |
| 12    | Offline Support & Caching        | 🔲 Pending     |
| 13    | Localization (AR / EN)           | 🔲 Pending     |
| 14    | Testing & QA                     | 🔲 Pending     |
| 15    | Deployment & Release             | 🔲 Pending     |

> See [FLUTTER_TECHNICAL_PLAN.md](./FLUTTER_TECHNICAL_PLAN.md) for the full phased technical plan.

---

## 📁 Key Documents

| Document                                                 | Description                                 |
| -------------------------------------------------------- | ------------------------------------------- |
| [FLUTTER_TECHNICAL_PLAN.md](./FLUTTER_TECHNICAL_PLAN.md) | Full phased Flutter implementation plan     |
| [TECHNICAL_PLAN.md](./TECHNICAL_PLAN.md)                 | Full system technical plan (API, DB, infra) |
| [UI_UX_DESIGN_PLAN.md](./UI_UX_DESIGN_PLAN.md)           | UI/UX design guidelines                     |

---

## 🔒 Security

- JWT tokens stored in **Keychain (iOS) / Keystore (Android)** via `flutter_secure_storage`
- Certificate pinning via Dio interceptor
- Code obfuscation enabled on release builds (`--obfuscate`)
- All inputs validated client-side and server-side
- Payment handled via **Stripe SDK** — no card data stored locally

---

## 🌍 Localization

The app supports **Arabic (AR)** and **English (EN)** with full RTL layout support.

```
lib/l10n/
├── app_ar.arb    # Arabic translations
└── app_en.arb    # English translations
```

---

## 🤝 Contributing

1. Create a branch from `develop`: `git checkout -b feature/your-feature-name`
2. Follow the Clean Architecture structure under `lib/features/`
3. Run `flutter analyze` — zero warnings required
4. Write unit tests for use cases & BLoC
5. Open a pull request to `develop`

---

## 📄 License

This project is proprietary software. All rights reserved © 2026 Rahlet Umrah.
