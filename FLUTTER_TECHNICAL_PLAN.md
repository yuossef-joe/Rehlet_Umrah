# RAHLET UMRAH — Flutter Mobile App Technical Plan

**Document Version:** 1.0  
**Last Updated:** March 8, 2026  
**Architecture:** Clean Architecture + BLoC State Management  
**Structure:** `core` — `features`

---

## Table of Contents

1. [Architecture Overview](#1-architecture-overview)
2. [Project Structure](#2-project-structure)
3. [Tech Stack & Packages](#3-tech-stack--packages)
4. [Phase 1 — Project Foundation & Core Layer](#phase-1--project-foundation--core-layer)
5. [Phase 2 — Authentication Feature](#phase-2--authentication-feature)
6. [Phase 3 — Home & Package Discovery Feature](#phase-3--home--package-discovery-feature)
7. [Phase 4 — Package Details & Favorites Feature](#phase-4--package-details--favorites-feature)
8. [Phase 5 — Booking Feature](#phase-5--booking-feature)
9. [Phase 6 — Payment Feature](#phase-6--payment-feature)
10. [Phase 7 — User Dashboard & Profile Feature](#phase-7--user-dashboard--profile-feature)
11. [Phase 8 — Notifications Feature](#phase-8--notifications-feature)
12. [Phase 9 — Reviews & Ratings Feature](#phase-9--reviews--ratings-feature)
13. [Phase 10 — Vendor Dashboard Feature](#phase-10--vendor-dashboard-feature)
14. [Phase 11 — Search & Filtering Feature](#phase-11--search--filtering-feature)
15. [Phase 12 — Offline Support & Caching](#phase-12--offline-support--caching)
16. [Phase 13 — Localization (AR / EN)](#phase-13--localization-ar--en)
17. [Phase 14 — Testing & QA](#phase-14--testing--qa)
18. [Phase 15 — Deployment & Release](#phase-15--deployment--release)

---

## 1. Architecture Overview

### Clean Architecture Layers (per feature)

```
┌─────────────────────────────────────────────────┐
│                Presentation Layer               │
│  (Screens / Widgets / BLoC / States / Events)   │
├─────────────────────────────────────────────────┤
│                  Domain Layer                    │
│    (Entities / Use Cases / Repository Contracts) │
├─────────────────────────────────────────────────┤
│                   Data Layer                     │
│  (Models / Data Sources / Repository Impl)       │
│  (Remote via Retrofit+Dio / Local via Hive)      │
└─────────────────────────────────────────────────┘
```

### BLoC Pattern Flow

```
UI (Screen/Widget)
    │  dispatches
    ▼
  Event
    │  received by
    ▼
  BLoC  ──► calls Use Case ──► calls Repository ──► Data Source
    │                                                    │
    ▼                                                    ▼
  State (Emitted)                              API (Remote) / Cache (Local)
    │
    ▼
UI Rebuilds (BlocBuilder / BlocConsumer)
```

---

## 2. Project Structure

```
lib/
├── main.dart
├── rehlet_umrah.dart                  # MaterialApp + BlocProviders + Router
│
├── core/
│   ├── base/                          # Base BLoC, State, Event, Builders (existing)
│   │   ├── base_bloc.dart
│   │   ├── base_state.dart
│   │   ├── base_event.dart
│   │   ├── base_builder.dart
│   │   ├── base_consumer.dart
│   │   ├── base_listener.dart
│   │   ├── base_selector.dart
│   │   └── base_state_widget.dart
│   │
│   ├── di/                            # Dependency Injection (GetIt)
│   │   └── injection_container.dart
│   │
│   ├── handler/                       # Error & Fetch Handlers
│   │   └── fetch_handler.dart
│   │
│   ├── helpers/                       # Utility Helpers
│   │   ├── extensions.dart
│   │   ├── validators.dart
│   │   ├── date_utils.dart
│   │   └── secure_storage_helper.dart
│   │
│   ├── networking/                    # Dio Client, Interceptors, API Constants
│   │   ├── api_constants.dart
│   │   ├── api_result.dart
│   │   ├── dio_factory.dart
│   │   ├── failures.dart
│   │   └── network_exceptions.dart
│   │
│   ├── resources/                     # Theme, Colors, Fonts, Strings, Assets
│   │   ├── assets_manager.dart
│   │   ├── color_manager.dart
│   │   ├── constant.dart
│   │   ├── font_manager.dart
│   │   ├── string_manager.dart
│   │   ├── style_manager.dart
│   │   ├── theme_manager.dart
│   │   └── values_manager.dart
│   │
│   ├── routing/                       # App Router & Route Names
│   │   ├── app_router.dart
│   │   └── routes.dart
│   │
│   └── widget/                        # Shared/Reusable Widgets
│       ├── no_connection_screen.dart
│       ├── unified_state_widgets.dart
│       ├── custom_button.dart
│       ├── custom_text_field.dart
│       ├── loading_widget.dart
│       ├── error_widget.dart
│       ├── shimmer_loading.dart
│       └── cached_image.dart
│
├── features/
│   ├── auth/
│   │   ├── data/
│   │   │   ├── models/
│   │   │   │   ├── login_request_model.dart
│   │   │   │   ├── login_request_model.g.dart
│   │   │   │   ├── register_request_model.dart
│   │   │   │   ├── register_request_model.g.dart
│   │   │   │   ├── otp_request_model.dart
│   │   │   │   ├── user_model.dart
│   │   │   │   └── user_model.g.dart
│   │   │   ├── data_sources/
│   │   │   │   ├── auth_remote_data_source.dart       # Retrofit API
│   │   │   │   └── auth_local_data_source.dart        # Token storage
│   │   │   └── repos/
│   │   │       └── auth_repository_impl.dart
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── user_entity.dart
│   │   │   ├── repos/
│   │   │   │   └── auth_repository.dart               # Abstract contract
│   │   │   └── use_cases/
│   │   │       ├── login_use_case.dart
│   │   │       ├── register_use_case.dart
│   │   │       ├── send_otp_use_case.dart
│   │   │       ├── verify_otp_use_case.dart
│   │   │       ├── refresh_token_use_case.dart
│   │   │       └── logout_use_case.dart
│   │   └── presentation/
│   │       ├── bloc/
│   │       │   ├── auth_bloc.dart
│   │       │   ├── auth_event.dart
│   │       │   └── auth_state.dart
│   │       ├── screens/
│   │       │   ├── splash_screen.dart
│   │       │   ├── onboarding_screen.dart
│   │       │   ├── login_screen.dart
│   │       │   ├── register_screen.dart
│   │       │   └── otp_verification_screen.dart
│   │       └── widgets/
│   │           ├── phone_input_field.dart
│   │           └── otp_input_field.dart
│   │
│   ├── home/
│   │   ├── data/
│   │   │   ├── models/
│   │   │   │   ├── package_model.dart
│   │   │   │   ├── package_model.g.dart
│   │   │   │   ├── vendor_model.dart
│   │   │   │   └── vendor_model.g.dart
│   │   │   ├── data_sources/
│   │   │   │   └── home_remote_data_source.dart
│   │   │   └── repos/
│   │   │       └── home_repository_impl.dart
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   ├── package_entity.dart
│   │   │   │   └── vendor_entity.dart
│   │   │   ├── repos/
│   │   │   │   └── home_repository.dart
│   │   │   └── use_cases/
│   │   │       ├── get_packages_use_case.dart
│   │   │       ├── get_trending_use_case.dart
│   │   │       └── get_recommendations_use_case.dart
│   │   └── presentation/
│   │       ├── bloc/
│   │       │   ├── home_bloc.dart
│   │       │   ├── home_event.dart
│   │       │   └── home_state.dart
│   │       ├── screens/
│   │       │   └── home_screen.dart
│   │       └── widgets/
│   │           ├── package_card.dart
│   │           ├── trending_section.dart
│   │           ├── category_chips.dart
│   │           └── home_banner.dart
│   │
│   ├── package_details/
│   │   ├── data/
│   │   │   ├── models/
│   │   │   │   ├── package_details_model.dart
│   │   │   │   └── review_model.dart
│   │   │   ├── data_sources/
│   │   │   │   └── package_details_remote_data_source.dart
│   │   │   └── repos/
│   │   │       └── package_details_repository_impl.dart
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── package_details_entity.dart
│   │   │   ├── repos/
│   │   │   │   └── package_details_repository.dart
│   │   │   └── use_cases/
│   │   │       ├── get_package_details_use_case.dart
│   │   │       ├── check_availability_use_case.dart
│   │   │       ├── add_to_favorites_use_case.dart
│   │   │       └── remove_from_favorites_use_case.dart
│   │   └── presentation/
│   │       ├── bloc/
│   │       │   ├── package_details_bloc.dart
│   │       │   ├── package_details_event.dart
│   │       │   └── package_details_state.dart
│   │       ├── screens/
│   │       │   └── package_details_screen.dart
│   │       └── widgets/
│   │           ├── itinerary_widget.dart
│   │           ├── reviews_section.dart
│   │           ├── vendor_info_card.dart
│   │           └── availability_badge.dart
│   │
│   ├── booking/
│   │   ├── data/
│   │   │   ├── models/
│   │   │   │   ├── booking_request_model.dart
│   │   │   │   ├── booking_model.dart
│   │   │   │   └── booking_model.g.dart
│   │   │   ├── data_sources/
│   │   │   │   └── booking_remote_data_source.dart
│   │   │   └── repos/
│   │   │       └── booking_repository_impl.dart
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── booking_entity.dart
│   │   │   ├── repos/
│   │   │   │   └── booking_repository.dart
│   │   │   └── use_cases/
│   │   │       ├── create_booking_use_case.dart
│   │   │       ├── get_booking_details_use_case.dart
│   │   │       ├── get_user_bookings_use_case.dart
│   │   │       ├── cancel_booking_use_case.dart
│   │   │       └── update_contact_info_use_case.dart
│   │   └── presentation/
│   │       ├── bloc/
│   │       │   ├── booking_bloc.dart
│   │       │   ├── booking_event.dart
│   │       │   └── booking_state.dart
│   │       ├── screens/
│   │       │   ├── booking_screen.dart
│   │       │   ├── contact_info_screen.dart
│   │       │   ├── booking_summary_screen.dart
│   │       │   └── booking_confirmation_screen.dart
│   │       └── widgets/
│   │           ├── participant_counter.dart
│   │           ├── contact_info_form.dart
│   │           ├── price_summary_widget.dart
│   │           └── booking_status_badge.dart
│   │
│   ├── payment/
│   │   ├── data/
│   │   │   ├── models/
│   │   │   │   ├── payment_request_model.dart
│   │   │   │   ├── payment_model.dart
│   │   │   │   └── payment_model.g.dart
│   │   │   ├── data_sources/
│   │   │   │   └── payment_remote_data_source.dart
│   │   │   └── repos/
│   │   │       └── payment_repository_impl.dart
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── payment_entity.dart
│   │   │   ├── repos/
│   │   │   │   └── payment_repository.dart
│   │   │   └── use_cases/
│   │   │       ├── initiate_payment_use_case.dart
│   │   │       ├── get_payment_details_use_case.dart
│   │   │       ├── retry_payment_use_case.dart
│   │   │       └── request_refund_use_case.dart
│   │   └── presentation/
│   │       ├── bloc/
│   │       │   ├── payment_bloc.dart
│   │       │   ├── payment_event.dart
│   │       │   └── payment_state.dart
│   │       ├── screens/
│   │       │   ├── payment_screen.dart
│   │       │   └── payment_result_screen.dart
│   │       └── widgets/
│   │           ├── payment_method_selector.dart
│   │           └── payment_summary_card.dart
│   │
│   ├── profile/
│   │   ├── data/
│   │   │   ├── models/
│   │   │   │   └── profile_model.dart
│   │   │   ├── data_sources/
│   │   │   │   └── profile_remote_data_source.dart
│   │   │   └── repos/
│   │   │       └── profile_repository_impl.dart
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── profile_entity.dart
│   │   │   ├── repos/
│   │   │   │   └── profile_repository.dart
│   │   │   └── use_cases/
│   │   │       ├── get_profile_use_case.dart
│   │   │       ├── update_profile_use_case.dart
│   │   │       └── delete_account_use_case.dart
│   │   └── presentation/
│   │       ├── bloc/
│   │       │   ├── profile_bloc.dart
│   │       │   ├── profile_event.dart
│   │       │   └── profile_state.dart
│   │       ├── screens/
│   │       │   ├── profile_screen.dart
│   │       │   ├── edit_profile_screen.dart
│   │       │   └── settings_screen.dart
│   │       └── widgets/
│   │           ├── profile_header.dart
│   │           └── settings_tile.dart
│   │
│   ├── notifications/
│   │   ├── data/
│   │   │   ├── models/
│   │   │   │   └── notification_model.dart
│   │   │   ├── data_sources/
│   │   │   │   └── notification_remote_data_source.dart
│   │   │   └── repos/
│   │   │       └── notification_repository_impl.dart
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── notification_entity.dart
│   │   │   ├── repos/
│   │   │   │   └── notification_repository.dart
│   │   │   └── use_cases/
│   │   │       ├── get_notifications_use_case.dart
│   │   │       ├── mark_as_read_use_case.dart
│   │   │       └── delete_notification_use_case.dart
│   │   └── presentation/
│   │       ├── bloc/
│   │       │   ├── notification_bloc.dart
│   │       │   ├── notification_event.dart
│   │       │   └── notification_state.dart
│   │       ├── screens/
│   │       │   └── notifications_screen.dart
│   │       └── widgets/
│   │           └── notification_tile.dart
│   │
│   ├── reviews/
│   │   ├── data/
│   │   │   ├── models/
│   │   │   │   ├── review_model.dart
│   │   │   │   └── review_request_model.dart
│   │   │   ├── data_sources/
│   │   │   │   └── review_remote_data_source.dart
│   │   │   └── repos/
│   │   │       └── review_repository_impl.dart
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── review_entity.dart
│   │   │   ├── repos/
│   │   │   │   └── review_repository.dart
│   │   │   └── use_cases/
│   │   │       ├── submit_review_use_case.dart
│   │   │       └── get_reviews_use_case.dart
│   │   └── presentation/
│   │       ├── bloc/
│   │       │   ├── review_bloc.dart
│   │       │   ├── review_event.dart
│   │       │   └── review_state.dart
│   │       ├── screens/
│   │       │   └── write_review_screen.dart
│   │       └── widgets/
│   │           ├── review_card.dart
│   │           ├── rating_bar.dart
│   │           └── review_summary.dart
│   │
│   ├── vendor_dashboard/
│   │   ├── data/
│   │   │   ├── models/
│   │   │   │   ├── vendor_booking_model.dart
│   │   │   │   ├── booking_role_model.dart
│   │   │   │   └── vendor_analytics_model.dart
│   │   │   ├── data_sources/
│   │   │   │   └── vendor_remote_data_source.dart
│   │   │   └── repos/
│   │   │       └── vendor_repository_impl.dart
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   ├── vendor_booking_entity.dart
│   │   │   │   └── booking_role_entity.dart
│   │   │   ├── repos/
│   │   │   │   └── vendor_repository.dart
│   │   │   └── use_cases/
│   │   │       ├── get_vendor_bookings_use_case.dart
│   │   │       ├── update_booking_status_use_case.dart
│   │   │       ├── create_booking_role_use_case.dart
│   │   │       ├── update_booking_role_use_case.dart
│   │   │       ├── delete_booking_role_use_case.dart
│   │   │       ├── get_vendor_analytics_use_case.dart
│   │   │       └── manage_packages_use_case.dart
│   │   └── presentation/
│   │       ├── bloc/
│   │       │   ├── vendor_bloc.dart
│   │       │   ├── vendor_event.dart
│   │       │   └── vendor_state.dart
│   │       ├── screens/
│   │       │   ├── vendor_dashboard_screen.dart
│   │       │   ├── vendor_bookings_screen.dart
│   │       │   ├── booking_roles_screen.dart
│   │       │   ├── vendor_packages_screen.dart
│   │       │   └── vendor_analytics_screen.dart
│   │       └── widgets/
│   │           ├── booking_role_card.dart
│   │           ├── role_form_dialog.dart
│   │           └── vendor_stats_card.dart
│   │
│   └── search/
│       ├── data/
│       │   ├── models/
│       │   │   └── search_result_model.dart
│       │   ├── data_sources/
│       │   │   └── search_remote_data_source.dart
│       │   └── repos/
│       │       └── search_repository_impl.dart
│       ├── domain/
│       │   ├── repos/
│       │   │   └── search_repository.dart
│       │   └── use_cases/
│       │       ├── search_packages_use_case.dart
│       │       └── search_vendors_use_case.dart
│       └── presentation/
│           ├── bloc/
│           │   ├── search_bloc.dart
│           │   ├── search_event.dart
│           │   └── search_state.dart
│           ├── screens/
│           │   └── search_screen.dart
│           └── widgets/
│               ├── search_bar_widget.dart
│               ├── filter_bottom_sheet.dart
│               └── search_result_card.dart
│
├── l10n/                              # Localization files
│   ├── app_ar.arb
│   └── app_en.arb
│
└── assets/
    ├── images/
    ├── icons/
    └── fonts/
```

---

## 3. Tech Stack & Packages

| Category              | Package                                | Purpose                                |
| --------------------- | -------------------------------------- | -------------------------------------- |
| **State Management**  | `flutter_bloc`                         | BLoC pattern implementation            |
| **Code Generation**   | `freezed`, `freezed_annotation`        | Immutable states, events, union types  |
| **DI**                | `get_it`                               | Service locator / dependency injection |
| **Networking**        | `dio`                                  | HTTP client                            |
| **API Code Gen**      | `retrofit`, `retrofit_generator`       | Type-safe API client generation        |
| **Serialization**     | `json_serializable`, `json_annotation` | JSON model serialization               |
| **Secure Storage**    | `flutter_secure_storage`               | Token & sensitive data storage         |
| **Local Cache**       | `hive`, `hive_flutter`                 | Local persistent caching               |
| **Localization**      | `flutter_localizations`, `intl`        | Arabic & English support               |
| **Responsive UI**     | `flutter_screenutil`                   | Responsive dimensions                  |
| **Images**            | `cached_network_image`                 | Network image caching                  |
| **SVG**               | `flutter_svg`                          | SVG asset rendering                    |
| **Loading Effects**   | `shimmer`                              | Shimmer loading placeholders           |
| **Pagination**        | `infinite_scroll_pagination`           | Infinite scroll lists                  |
| **Connectivity**      | `flutter_offline`                      | Offline detection                      |
| **Location**          | `geolocator`, `geocoding`              | User location services                 |
| **Splash**            | `flutter_native_splash`                | Native splash screen                   |
| **Navigation Bottom** | `stylish_bottom_bar`                   | Bottom navigation bar                  |
| **UI Kit**            | `getwidget`                            | Pre-built UI components                |
| **Snackbars**         | `awesome_snackbar_content`             | Styled snackbar messages               |
| **URLs**              | `url_launcher`                         | Launch URLs, WhatsApp, etc.            |
| **Validation**        | `validators`                           | Input validation utilities             |
| **Hot Reload**        | `flutter_phoenix`                      | Full app restart                       |
| **Logging**           | `pretty_dio_logger`                    | Network request logging                |
| **Build Runner**      | `build_runner`                         | Code generation runner                 |
| **Lint**              | `very_good_analysis`                   | Strict lint rules                      |

---

## Phase 1 — Project Foundation & Core Layer

**Goal:** Set up the project skeleton, dependency injection, networking layer, theming, routing, and all shared core utilities.

### Tasks

| #   | Task                                                                | Status     |
| --- | ------------------------------------------------------------------- | ---------- |
| 1   | Initialize Flutter project with folder structure                    | ✅ Done    |
| 2   | Configure `pubspec.yaml` with all dependencies                      | ✅ Done    |
| 3   | Set up `analysis_options.yaml` (very_good_analysis)                 | ✅ Done    |
| 4   | Set up base BLoC classes (base_bloc, base_state, base_event)        | ✅ Done    |
| 5   | Configure Dio factory with interceptors (auth token, logger, error) | 🔲 To Do   |
| 6   | Create `api_constants.dart` — base URL, endpoints map               | 🔲 To Do   |
| 7   | Build `api_result.dart` — sealed class for Success / Failure        | 🔲 To Do   |
| 8   | Build `network_exceptions.dart` — DioException mapping              | 🔲 To Do   |
| 9   | Set up GetIt `injection_container.dart` — register all services     | 🔲 To Do   |
| 10  | Configure `app_router.dart` with named routes                       | 🔲 To Do   |
| 11  | Set up theme (colors, fonts, text styles, dark/light)               | ✅ Partial |
| 12  | Create shared widgets (button, text field, loading, error, shimmer) | 🔲 To Do   |
| 13  | Set up `flutter_screenutil` initialization                          | 🔲 To Do   |
| 14  | Configure `flutter_native_splash`                                   | 🔲 To Do   |
| 15  | Set up secure storage helper for JWT tokens                         | 🔲 To Do   |
| 16  | Set up Hive for local caching                                       | 🔲 To Do   |
| 17  | Create extension methods (context, string, widget)                  | 🔲 To Do   |
| 18  | Configure `l10n` for AR/EN localization setup                       | 🔲 To Do   |

### Key Files to Implement

```
core/di/injection_container.dart
core/networking/api_constants.dart
core/networking/api_result.dart
core/networking/dio_factory.dart
core/networking/network_exceptions.dart
core/routing/app_router.dart
core/routing/routes.dart
core/helpers/extensions.dart
core/helpers/validators.dart
core/helpers/secure_storage_helper.dart
core/widget/custom_button.dart
core/widget/custom_text_field.dart
core/widget/loading_widget.dart
core/widget/error_widget.dart
core/widget/shimmer_loading.dart
core/widget/cached_image.dart
```

### API Constants Structure

```dart
class ApiConstants {
  static const String baseUrl = 'https://api.rahletumrah.com/v1';

  // Auth
  static const String register = '/auth/register';
  static const String sendOtp = '/auth/send-otp';
  static const String verifyOtp = '/auth/verify-otp';
  static const String login = '/auth/login';
  static const String refreshToken = '/auth/refresh-token';
  static const String logout = '/auth/logout';

  // Packages
  static const String packages = '/packages';
  static const String trending = '/trending';
  static const String recommendations = '/recommendations';

  // Bookings
  static const String bookings = '/bookings';

  // Payments
  static const String payments = '/payments/initiate';

  // Users
  static const String userProfile = '/users/me';
  static const String userBookings = '/users/me/bookings';

  // Notifications
  static const String notifications = '/notifications';

  // Search
  static const String searchPackages = '/search/packages';
  static const String searchVendors = '/search/vendors';

  // Reviews
  static const String reviews = '/reviews';

  // Vendors
  static const String vendors = '/vendors';
}
```

### Dio Factory

```dart
class DioFactory {
  static Dio getDio() {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    dio.interceptors.addAll([
      AuthInterceptor(),       // Attach JWT token
      PrettyDioLogger(
        requestBody: true,
        responseBody: true,
      ),
      ErrorInterceptor(),      // Map errors to failures
    ]);

    return dio;
  }
}
```

### Dependency Injection Setup

```dart
final getIt = GetIt.instance;

Future<void> initDependencies() async {
  // ─── Core ───
  getIt.registerLazySingleton<Dio>(() => DioFactory.getDio());
  getIt.registerLazySingleton<SecureStorageHelper>(() => SecureStorageHelper());

  // ─── Auth Feature ───
  getIt.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSource(getIt<Dio>()),
  );
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(getIt<AuthRemoteDataSource>()),
  );
  getIt.registerFactory(() => LoginUseCase(getIt<AuthRepository>()));
  getIt.registerFactory(() => RegisterUseCase(getIt<AuthRepository>()));
  getIt.registerFactory(() => AuthBloc(
    loginUseCase: getIt<LoginUseCase>(),
    registerUseCase: getIt<RegisterUseCase>(),
  ));

  // ... repeat for each feature
}
```

---

## Phase 2 — Authentication Feature

**Goal:** Full phone-based OTP authentication — register, login, verify OTP, token management.

### Tasks

| #   | Task                                                                        | Status   |
| --- | --------------------------------------------------------------------------- | -------- |
| 1   | Create `UserModel` + `UserEntity` with freezed                              | 🔲 To Do |
| 2   | Create request models (login, register, OTP)                                | 🔲 To Do |
| 3   | Build `AuthRemoteDataSource` with Retrofit                                  | 🔲 To Do |
| 4   | Build `AuthLocalDataSource` — save/read/clear tokens                        | 🔲 To Do |
| 5   | Define `AuthRepository` abstract contract                                   | 🔲 To Do |
| 6   | Implement `AuthRepositoryImpl`                                              | 🔲 To Do |
| 7   | Create use cases: Login, Register, SendOTP, VerifyOTP, RefreshToken, Logout | 🔲 To Do |
| 8   | Build `AuthBloc` + `AuthEvent` + `AuthState`                                | 🔲 To Do |
| 9   | Build Splash Screen — check token, route accordingly                        | 🔲 To Do |
| 10  | Build Onboarding Screen (first-time users)                                  | 🔲 To Do |
| 11  | Build Login Screen (phone input → OTP)                                      | 🔲 To Do |
| 12  | Build Register Screen (name + phone → OTP)                                  | 🔲 To Do |
| 13  | Build OTP Verification Screen (6-digit input + timer)                       | 🔲 To Do |
| 14  | Register Auth DI in `injection_container.dart`                              | 🔲 To Do |
| 15  | Add auth routes in `app_router.dart`                                        | 🔲 To Do |

### Auth BLoC Events & States

```dart
// Events
@freezed
class AuthEvent with _$AuthEvent {
  const factory AuthEvent.login({required String phone}) = LoginEvent;
  const factory AuthEvent.register({required String name, required String phone}) = RegisterEvent;
  const factory AuthEvent.sendOtp({required String phone}) = SendOtpEvent;
  const factory AuthEvent.verifyOtp({required String phone, required String otp}) = VerifyOtpEvent;
  const factory AuthEvent.refreshToken() = RefreshTokenEvent;
  const factory AuthEvent.logout() = LogoutEvent;
  const factory AuthEvent.checkAuth() = CheckAuthEvent;
}

// States
@freezed
class AuthState with _$AuthState {
  const factory AuthState.initial() = AuthInitial;
  const factory AuthState.loading() = AuthLoading;
  const factory AuthState.otpSent({required String phone}) = OtpSent;
  const factory AuthState.authenticated({required UserEntity user}) = Authenticated;
  const factory AuthState.unauthenticated() = Unauthenticated;
  const factory AuthState.error({required String message}) = AuthError;
}
```

### API Endpoints Used

| Method | Endpoint              | Purpose                  |
| ------ | --------------------- | ------------------------ |
| POST   | `/auth/register`      | Register with name+phone |
| POST   | `/auth/send-otp`      | Send OTP to phone        |
| POST   | `/auth/verify-otp`    | Verify OTP code          |
| POST   | `/auth/login`         | Login with phone         |
| POST   | `/auth/refresh-token` | Refresh JWT              |
| POST   | `/auth/logout`        | Logout                   |

---

## Phase 3 — Home & Package Discovery Feature

**Goal:** Home screen with trending packages, recommendations, and featured vendors.

### Tasks

| #   | Task                                                             | Status   |
| --- | ---------------------------------------------------------------- | -------- |
| 1   | Create `PackageModel` / `PackageEntity`                          | 🔲 To Do |
| 2   | Create `VendorModel` / `VendorEntity`                            | 🔲 To Do |
| 3   | Build `HomeRemoteDataSource` with Retrofit                       | 🔲 To Do |
| 4   | Define & implement `HomeRepository`                              | 🔲 To Do |
| 5   | Create use cases: GetPackages, GetTrending, GetRecommendations   | 🔲 To Do |
| 6   | Build `HomeBloc` + events + states                               | 🔲 To Do |
| 7   | Build Home Screen with sections (banner, trending, categories)   | 🔲 To Do |
| 8   | Build `PackageCard` widget                                       | 🔲 To Do |
| 9   | Build `TrendingSection` carousel                                 | 🔲 To Do |
| 10  | Build `CategoryChips` (Umrah / Hajj / Extended)                  | 🔲 To Do |
| 11  | Set up `Bottom Navigation Bar` (Home, Search, Bookings, Profile) | 🔲 To Do |
| 12  | Register Home DI in `injection_container.dart`                   | 🔲 To Do |

### Home BLoC States

```dart
@freezed
class HomeState with _$HomeState {
  const factory HomeState.initial() = HomeInitial;
  const factory HomeState.loading() = HomeLoading;
  const factory HomeState.loaded({
    required List<PackageEntity> trending,
    required List<PackageEntity> recommended,
    required List<PackageEntity> packages,
  }) = HomeLoaded;
  const factory HomeState.error({required String message}) = HomeError;
}
```

### API Endpoints Used

| Method | Endpoint           | Purpose                   |
| ------ | ------------------ | ------------------------- |
| GET    | `/packages`        | List packages (paginated) |
| GET    | `/trending`        | Trending packages         |
| GET    | `/recommendations` | Personalized picks        |

---

## Phase 4 — Package Details & Favorites Feature

**Goal:** Full package details screen with itinerary, vendor info, reviews, and favorite toggle.

### Tasks

| #   | Task                                                               | Status   |
| --- | ------------------------------------------------------------------ | -------- |
| 1   | Create `PackageDetailsModel` / `PackageDetailsEntity`              | 🔲 To Do |
| 2   | Build `PackageDetailsRemoteDataSource`                             | 🔲 To Do |
| 3   | Define & implement `PackageDetailsRepository`                      | 🔲 To Do |
| 4   | Create use cases: GetDetails, CheckAvailability, AddFav, RemoveFav | 🔲 To Do |
| 5   | Build `PackageDetailsBloc`                                         | 🔲 To Do |
| 6   | Build Package Details Screen                                       | 🔲 To Do |
| 7   | Build Itinerary Timeline widget                                    | 🔲 To Do |
| 8   | Build Vendor Info Card                                             | 🔲 To Do |
| 9   | Build Reviews Section (preview, link to full)                      | 🔲 To Do |
| 10  | Build Availability Badge                                           | 🔲 To Do |
| 11  | Implement "Book Now" button → navigate to booking                  | 🔲 To Do |
| 12  | Register PackageDetails DI                                         | 🔲 To Do |

### API Endpoints Used

| Method | Endpoint                     | Purpose               |
| ------ | ---------------------------- | --------------------- |
| GET    | `/packages/:id`              | Package details       |
| GET    | `/packages/:id/reviews`      | Package reviews       |
| GET    | `/packages/:id/availability` | Check seats available |
| POST   | `/packages/:id/favorites`    | Add to favorites      |
| DELETE | `/packages/:id/favorites`    | Remove from favorites |

---

## Phase 5 — Booking Feature

**Goal:** Complete booking flow — select participants, enter contact info, review summary, create booking.

### Tasks

| #   | Task                                                                         | Status   |
| --- | ---------------------------------------------------------------------------- | -------- |
| 1   | Create `BookingModel` / `BookingEntity`                                      | 🔲 To Do |
| 2   | Create `BookingRequestModel`                                                 | 🔲 To Do |
| 3   | Build `BookingRemoteDataSource`                                              | 🔲 To Do |
| 4   | Define & implement `BookingRepository`                                       | 🔲 To Do |
| 5   | Create use cases: Create, GetDetails, GetUserBookings, Cancel, UpdateContact | 🔲 To Do |
| 6   | Build `BookingBloc`                                                          | 🔲 To Do |
| 7   | Build Booking Screen (participant count)                                     | 🔲 To Do |
| 8   | Build Contact Info Screen (phone, email, notes)                              | 🔲 To Do |
| 9   | Build Booking Summary Screen (review before pay)                             | 🔲 To Do |
| 10  | Build Booking Confirmation Screen (success + ref#)                           | 🔲 To Do |
| 11  | Register Booking DI                                                          | 🔲 To Do |

### Booking Flow (Screen Sequence)

```
PackageDetailsScreen
    └── [Book Now] ──► BookingScreen (select participants)
                           └── [Next] ──► ContactInfoScreen (phone, email, notes)
                                             └── [Next] ──► BookingSummaryScreen (review all)
                                                               └── [Proceed to Payment] ──► PaymentScreen
                                                                                              └── BookingConfirmationScreen
```

### API Endpoints Used

| Method | Endpoint                     | Purpose             |
| ------ | ---------------------------- | ------------------- |
| POST   | `/bookings`                  | Create a booking    |
| GET    | `/bookings/:id`              | Get booking details |
| GET    | `/bookings`                  | Get user bookings   |
| PUT    | `/bookings/:id/contact-info` | Update contact info |
| PUT    | `/bookings/:id/cancel`       | Cancel booking      |

---

## Phase 6 — Payment Feature

**Goal:** Payment integration — select method, process payment via Stripe, handle success/failure.

### Tasks

| #   | Task                                                  | Status   |
| --- | ----------------------------------------------------- | -------- |
| 1   | Create `PaymentModel` / `PaymentEntity`               | 🔲 To Do |
| 2   | Build `PaymentRemoteDataSource`                       | 🔲 To Do |
| 3   | Define & implement `PaymentRepository`                | 🔲 To Do |
| 4   | Create use cases: Initiate, GetDetails, Retry, Refund | 🔲 To Do |
| 5   | Build `PaymentBloc`                                   | 🔲 To Do |
| 6   | Build Payment Screen (method selection + pay)         | 🔲 To Do |
| 7   | Build Payment Result Screen (success / failure)       | 🔲 To Do |
| 8   | Integrate Stripe SDK for Flutter (`flutter_stripe`)   | 🔲 To Do |
| 9   | Handle payment webhooks via deep links                | 🔲 To Do |
| 10  | Register Payment DI                                   | 🔲 To Do |

### Supported Payment Methods

| Method        | Implementation                |
| ------------- | ----------------------------- |
| Credit Card   | Stripe Payment Sheet          |
| Debit Card    | Stripe Payment Sheet          |
| Apple Pay     | Stripe Apple Pay integration  |
| Google Pay    | Stripe Google Pay integration |
| Bank Transfer | Manual + backend confirmation |

### API Endpoints Used

| Method | Endpoint              | Purpose         |
| ------ | --------------------- | --------------- |
| POST   | `/payments/initiate`  | Start payment   |
| GET    | `/payments/:id`       | Payment details |
| POST   | `/payments/:id/retry` | Retry payment   |
| POST   | `/refunds`            | Request refund  |
| GET    | `/refunds/:id`        | Refund status   |

---

## Phase 7 — User Dashboard & Profile Feature

**Goal:** User dashboard with bookings list, profile management, and app settings.

### Tasks

| #   | Task                                                       | Status   |
| --- | ---------------------------------------------------------- | -------- |
| 1   | Create `ProfileModel` / `ProfileEntity`                    | 🔲 To Do |
| 2   | Build `ProfileRemoteDataSource`                            | 🔲 To Do |
| 3   | Define & implement `ProfileRepository`                     | 🔲 To Do |
| 4   | Create use cases: GetProfile, UpdateProfile, DeleteAccount | 🔲 To Do |
| 5   | Build `ProfileBloc`                                        | 🔲 To Do |
| 6   | Build My Bookings Screen (list with status tabs)           | 🔲 To Do |
| 7   | Build Booking Detail Screen (full info + roles)            | 🔲 To Do |
| 8   | Build Profile Screen                                       | 🔲 To Do |
| 9   | Build Edit Profile Screen                                  | 🔲 To Do |
| 10  | Build Settings Screen (language, theme, logout)            | 🔲 To Do |
| 11  | Register Profile DI                                        | 🔲 To Do |

### API Endpoints Used

| Method | Endpoint                    | Purpose            |
| ------ | --------------------------- | ------------------ |
| GET    | `/users/me`                 | Get profile        |
| PUT    | `/users/me`                 | Update profile     |
| DELETE | `/users/me`                 | Delete account     |
| GET    | `/users/me/bookings`        | User's bookings    |
| GET    | `/users/me/booking-history` | Booking history    |
| PUT    | `/users/me/preferences`     | Update preferences |

---

## Phase 8 — Notifications Feature

**Goal:** Push notifications (FCM) + in-app notification list with read/unread management.

### Tasks

| #   | Task                                                                              | Status   |
| --- | --------------------------------------------------------------------------------- | -------- |
| 1   | Set up Firebase project + add `google-services.json` / `GoogleService-Info.plist` | 🔲 To Do |
| 2   | Add `firebase_messaging` + `flutter_local_notifications` packages                 | 🔲 To Do |
| 3   | Create `NotificationModel` / `NotificationEntity`                                 | 🔲 To Do |
| 4   | Build `NotificationRemoteDataSource`                                              | 🔲 To Do |
| 5   | Define & implement `NotificationRepository`                                       | 🔲 To Do |
| 6   | Create use cases: GetNotifications, MarkAsRead, Delete                            | 🔲 To Do |
| 7   | Build `NotificationBloc`                                                          | 🔲 To Do |
| 8   | Build Notifications Screen (list with badge count)                                | 🔲 To Do |
| 9   | Implement `NotificationService` — FCM token, foreground, background handling      | 🔲 To Do |
| 10  | Handle notification tap → deep link to relevant screen                            | 🔲 To Do |
| 11  | Register Notification DI                                                          | 🔲 To Do |

### API Endpoints Used

| Method | Endpoint                  | Purpose                |
| ------ | ------------------------- | ---------------------- |
| GET    | `/notifications`          | Get user notifications |
| PUT    | `/notifications/:id/read` | Mark as read           |
| DELETE | `/notifications/:id`      | Delete notification    |

---

## Phase 9 — Reviews & Ratings Feature

**Goal:** Allow users to submit reviews after completed bookings; display reviews on packages.

### Tasks

| #   | Task                                            | Status   |
| --- | ----------------------------------------------- | -------- |
| 1   | Create `ReviewModel` / `ReviewEntity`           | 🔲 To Do |
| 2   | Build `ReviewRemoteDataSource`                  | 🔲 To Do |
| 3   | Define & implement `ReviewRepository`           | 🔲 To Do |
| 4   | Create use cases: SubmitReview, GetReviews      | 🔲 To Do |
| 5   | Build `ReviewBloc`                              | 🔲 To Do |
| 6   | Build Write Review Screen (rating + text)       | 🔲 To Do |
| 7   | Build Review Card widget                        | 🔲 To Do |
| 8   | Build Rating Bar widget                         | 🔲 To Do |
| 9   | Build Review Summary widget (avg, distribution) | 🔲 To Do |
| 10  | Register Reviews DI                             | 🔲 To Do |

### API Endpoints Used

| Method | Endpoint                | Purpose         |
| ------ | ----------------------- | --------------- |
| GET    | `/packages/:id/reviews` | Get reviews     |
| POST   | `/bookings/:id/review`  | Submit a review |

---

## Phase 10 — Vendor Dashboard Feature

**Goal:** Vendor-side dashboard for managing bookings, booking roles, packages, and viewing analytics.

### Tasks

| #   | Task                                                                                      | Status   |
| --- | ----------------------------------------------------------------------------------------- | -------- |
| 1   | Create vendor-specific models (VendorBooking, BookingRole, Analytics)                     | 🔲 To Do |
| 2   | Build `VendorRemoteDataSource`                                                            | 🔲 To Do |
| 3   | Define & implement `VendorRepository`                                                     | 🔲 To Do |
| 4   | Create use cases: GetBookings, UpdateStatus, CRUD BookingRoles, Analytics, ManagePackages | 🔲 To Do |
| 5   | Build `VendorBloc`                                                                        | 🔲 To Do |
| 6   | Build Vendor Dashboard Screen (overview stats)                                            | 🔲 To Do |
| 7   | Build Vendor Bookings Screen (list + status filter)                                       | 🔲 To Do |
| 8   | Build Booking Roles Screen (CRUD roles per booking)                                       | 🔲 To Do |
| 9   | Build Role Form Dialog (add/edit role)                                                    | 🔲 To Do |
| 10  | Build Vendor Packages Screen (CRUD packages)                                              | 🔲 To Do |
| 11  | Build Vendor Analytics Screen (charts, stats)                                             | 🔲 To Do |
| 12  | Register Vendor DI                                                                        | 🔲 To Do |

### Booking Roles — Predefined Templates

| Role Template              | Description                                      |
| -------------------------- | ------------------------------------------------ |
| Guide Assignment           | Assign a qualified Umrah guide for the booking   |
| Accommodation Coordinator  | Manage hotel bookings and room assignments       |
| Transportation Coordinator | Arrange flights and ground transportation        |
| Documentation Handler      | Process visas and travel documents               |
| Customer Service           | Primary point of contact for customer            |
| Payment Processor          | Handle financial transactions and reconciliation |
| Health & Safety Officer    | Ensure all health protocols                      |

### API Endpoints Used

| Method | Endpoint                            | Purpose               |
| ------ | ----------------------------------- | --------------------- |
| GET    | `/vendors/:id/bookings`             | Vendor's bookings     |
| PUT    | `/vendors/:id/bookings/:booking_id` | Update booking status |
| GET    | `/bookings/:id/roles`               | Get booking roles     |
| POST   | `/bookings/:id/roles`               | Create a role         |
| PUT    | `/bookings/:id/roles/:role_id`      | Update a role         |
| DELETE | `/bookings/:id/roles/:role_id`      | Delete a role         |
| GET    | `/vendors/:id/packages`             | Vendor's packages     |
| POST   | `/vendors/:id/packages`             | Create package        |
| PUT    | `/vendors/:id/packages/:pkg_id`     | Update package        |
| DELETE | `/vendors/:id/packages/:pkg_id`     | Delete package        |
| GET    | `/vendors/:id/analytics`            | Vendor analytics      |

---

## Phase 11 — Search & Filtering Feature

**Goal:** Advanced search with filters for packages and vendors.

### Tasks

| #   | Task                                            | Status   |
| --- | ----------------------------------------------- | -------- |
| 1   | Create `SearchResultModel`                      | 🔲 To Do |
| 2   | Build `SearchRemoteDataSource`                  | 🔲 To Do |
| 3   | Define & implement `SearchRepository`           | 🔲 To Do |
| 4   | Create use cases: SearchPackages, SearchVendors | 🔲 To Do |
| 5   | Build `SearchBloc` with debounced text input    | 🔲 To Do |
| 6   | Build Search Screen with search bar             | 🔲 To Do |
| 7   | Build Filter Bottom Sheet                       | 🔲 To Do |
| 8   | Register Search DI                              | 🔲 To Do |

### Filter Parameters

```dart
class PackageFilter {
  final String? search;
  final String? type;            // umrah, hajj, extended_umrah
  final String? accommodation;   // basic, standard, premium, luxury
  final double? minPrice;
  final double? maxPrice;
  final DateTime? departureDateFrom;
  final DateTime? departureDateTo;
  final int? durationMin;
  final int? durationMax;
  final double? ratingMin;
  final String? sortBy;          // price, rating, departure_date
  final int page;
  final int limit;
}
```

### API Endpoints Used

| Method | Endpoint           | Purpose         |
| ------ | ------------------ | --------------- |
| GET    | `/search/packages` | Search packages |
| GET    | `/search/vendors`  | Search vendors  |

---

## Phase 12 — Offline Support & Caching

**Goal:** Enable offline browsing of cached data, queuing actions when offline, and sync on reconnect.

### Tasks

| #   | Task                                                | Status   |
| --- | --------------------------------------------------- | -------- |
| 1   | Set up Hive boxes for packages, bookings, profile   | 🔲 To Do |
| 2   | Implement cache-first strategy in repositories      | 🔲 To Do |
| 3   | Cache trending packages & recent searches           | 🔲 To Do |
| 4   | Cache user profile & bookings locally               | 🔲 To Do |
| 5   | Show cached data when offline via `flutter_offline` | 🔲 To Do |
| 6   | Display `NoConnectionScreen` on full offline state  | ✅ Done  |
| 7   | Add TTL (time-to-live) logic to cached data         | 🔲 To Do |

### Caching Strategy

| Data             | Cache Duration | Storage        |
| ---------------- | -------------- | -------------- |
| Package listings | 5 minutes      | Hive           |
| Package details  | 10 minutes     | Hive           |
| User profile     | 10 minutes     | Hive           |
| User bookings    | 5 minutes      | Hive           |
| JWT tokens       | Until expiry   | Secure Storage |
| Search history   | 30 days        | Hive           |

---

## Phase 13 — Localization (AR / EN)

**Goal:** Full Arabic & English support with RTL layout handling.

### Tasks

| #   | Task                                         | Status   |
| --- | -------------------------------------------- | -------- |
| 1   | Configure `l10n.yaml` and ARB files          | 🔲 To Do |
| 2   | Create `app_ar.arb` with all Arabic strings  | 🔲 To Do |
| 3   | Create `app_en.arb` with all English strings | 🔲 To Do |
| 4   | Run code generation for localization         | 🔲 To Do |
| 5   | Implement language switcher in settings      | 🔲 To Do |
| 6   | Persist selected locale in SharedPreferences | 🔲 To Do |
| 7   | Test RTL layout across all screens           | 🔲 To Do |

### Localization Setup

```yaml
# l10n.yaml
arb-dir: lib/l10n
template-arb-file: app_en.arb
output-localization-file: app_localizations.dart
```

---

## Phase 14 — Testing & QA

**Goal:** Comprehensive test coverage — unit, widget, integration, and BLoC tests.

### Tasks

| #   | Task                                         | Status   |
| --- | -------------------------------------------- | -------- |
| 1   | Unit tests for all use cases                 | 🔲 To Do |
| 2   | Unit tests for all repositories              | 🔲 To Do |
| 3   | BLoC tests for all BLoCs (events → states)   | 🔲 To Do |
| 4   | Widget tests for critical widgets            | 🔲 To Do |
| 5   | Integration tests for auth flow              | 🔲 To Do |
| 6   | Integration tests for booking flow           | 🔲 To Do |
| 7   | Integration tests for payment flow           | 🔲 To Do |
| 8   | Performance profiling (jank, memory)         | 🔲 To Do |
| 9   | Accessibility audit (font scaling, contrast) | 🔲 To Do |

### Test Structure

```
test/
├── core/
│   ├── networking/
│   │   └── dio_factory_test.dart
│   └── helpers/
│       └── validators_test.dart
├── features/
│   ├── auth/
│   │   ├── data/
│   │   │   └── auth_repository_impl_test.dart
│   │   ├── domain/
│   │   │   └── login_use_case_test.dart
│   │   └── presentation/
│   │       └── auth_bloc_test.dart
│   ├── home/
│   │   └── presentation/
│   │       └── home_bloc_test.dart
│   ├── booking/
│   │   ├── domain/
│   │   │   └── create_booking_use_case_test.dart
│   │   └── presentation/
│   │       └── booking_bloc_test.dart
│   └── payment/
│       └── presentation/
│           └── payment_bloc_test.dart
└── integration/
    ├── auth_flow_test.dart
    ├── booking_flow_test.dart
    └── payment_flow_test.dart
```

---

## Phase 15 — Deployment & Release

**Goal:** Prepare the app for production release on Google Play & Apple App Store.

### Tasks

| #   | Task                                                        | Status   |
| --- | ----------------------------------------------------------- | -------- |
| 1   | Configure app signing (keystore for Android, certs for iOS) | 🔲 To Do |
| 2   | Set up app icons & splash screen for all resolutions        | 🔲 To Do |
| 3   | Configure `build.gradle` for release builds                 | 🔲 To Do |
| 4   | Configure Xcode project for App Store release               | 🔲 To Do |
| 5   | Set up CI/CD with GitHub Actions for Flutter                | 🔲 To Do |
| 6   | Build production APK & AAB                                  | 🔲 To Do |
| 7   | Build production IPA                                        | 🔲 To Do |
| 8   | Create store listings (descriptions, screenshots)           | 🔲 To Do |
| 9   | Submit to Google Play Console for review                    | 🔲 To Do |
| 10  | Submit to App Store Connect for review                      | 🔲 To Do |
| 11  | Set up Firebase Crashlytics for crash reporting             | 🔲 To Do |
| 12  | Set up Firebase Analytics for usage tracking                | 🔲 To Do |

### CI/CD Pipeline (GitHub Actions)

```yaml
name: Flutter CI/CD

on:
  push:
    branches: [main, develop]
  pull_request:
    branches: [main]

jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: subosito/flutter-action@v2
        with:
          flutter-version: "3.x"
      - run: flutter pub get
      - run: flutter analyze
      - run: flutter test

  build-android:
    needs: test
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: subosito/flutter-action@v2
      - run: flutter build appbundle --release

  build-ios:
    needs: test
    runs-on: macos-latest
    steps:
      - uses: actions/checkout@v3
      - uses: subosito/flutter-action@v2
      - run: flutter build ipa --release
```

---

## Phase Summary & Timeline

| Phase | Feature                     | Est. Duration   | Dependencies  |
| ----- | --------------------------- | --------------- | ------------- |
| 1     | Project Foundation & Core   | 1–2 weeks       | —             |
| 2     | Authentication              | 1–2 weeks       | Phase 1       |
| 3     | Home & Package Discovery    | 1–2 weeks       | Phase 1, 2    |
| 4     | Package Details & Favorites | 1 week          | Phase 3       |
| 5     | Booking                     | 1–2 weeks       | Phase 4       |
| 6     | Payment                     | 1–2 weeks       | Phase 5       |
| 7     | User Dashboard & Profile    | 1 week          | Phase 2, 5    |
| 8     | Notifications (FCM)         | 1 week          | Phase 2       |
| 9     | Reviews & Ratings           | 1 week          | Phase 5       |
| 10    | Vendor Dashboard            | 2 weeks         | Phase 5       |
| 11    | Search & Filtering          | 1 week          | Phase 3       |
| 12    | Offline Support & Caching   | 1 week          | Phase 3, 7    |
| 13    | Localization (AR/EN)        | 1 week          | All UI phases |
| 14    | Testing & QA                | 2 weeks         | All phases    |
| 15    | Deployment & Release        | 1 week          | Phase 14      |
|       | **Total Estimated**         | **16–22 weeks** |               |

---

## Security Checklist (Mobile-Specific)

| Item                      | Implementation                                    |
| ------------------------- | ------------------------------------------------- |
| Token Storage             | `flutter_secure_storage` (Keychain / Keystore)    |
| Certificate Pinning       | Dio interceptor with SHA-256 pin                  |
| Root/Jailbreak Detection  | `flutter_jailbreak_detection` package             |
| Code Obfuscation          | `--obfuscate --split-debug-info` on release build |
| Biometric Auth (optional) | `local_auth` for Face ID / Fingerprint            |
| API Key Protection        | Keys in native code (not in Dart), env config     |
| Screen Capture Prevention | `flutter_windowmanager` FLAG_SECURE               |
| Input Validation          | Client-side + server-side validation              |

---

## Database Models Summary (Flutter Side)

| Entity               | Key Fields                                                                    |
| -------------------- | ----------------------------------------------------------------------------- |
| `UserEntity`         | id, phone, name, email, userType, status, isVerified                          |
| `PackageEntity`      | id, vendorId, name, type, price, duration, accommodation, dates, rating       |
| `BookingEntity`      | id, bookingNumber, packageId, participants, totalPrice, status, paymentStatus |
| `PaymentEntity`      | id, bookingId, amount, method, status, transactionId                          |
| `ReviewEntity`       | id, bookingId, userId, vendorId, packageId, rating, text, status              |
| `NotificationEntity` | id, type, title, message, isRead, createdAt                                   |
| `VendorEntity`       | id, businessName, licenseNumber, rating, status, isVerified                   |
| `BookingRoleEntity`  | id, bookingId, roleName, assignedTo, status, internalNotes                    |

---

**Document prepared on:** March 8, 2026  
**For:** Rahlet Umrah Mobile Development Team  
**Architecture:** Flutter + BLoC + Clean Architecture (core — features)  
**Status:** Ready for Implementation
