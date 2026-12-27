# Curaa — Pet Care & Wellness App

A Flutter client for pet parents: service booking (grooming, vet visits, sitting),
a pet profile and a product shop, backed by the team's REST API. See
[curaa.co.in](https://curaa.co.in) for the product site.

## Features in the app

- Email/password authentication with secure token storage (`flutter_secure_storage`)
- Pet onboarding and pet profile
- Product catalogue, product detail, cart and checkout screens
- Orders list and order detail
- Service list placeholder and provider-managed state (`provider`)
- Routing with `go_router`

## Status

This repository hosts the client-side Flutter application and is under active
development. The backend API is separate; point the app at it with `API_BASE_URL`.

## Getting started

```bash
flutter pub get
flutter run --dart-define=API_BASE_URL=http://10.0.2.2:3000   # Android emulator
# or leave the default (http://localhost:3000) for desktop/web/iOS simulator
```

`ApiConfig.baseUrl` reads the compile-time `API_BASE_URL` value
(`lib/config/api_config.dart`), so no code edit is needed to switch environments.
Placeholder `assets/images/` and `assets/icons/` directories exist so the
`pubspec.yaml` asset entries resolve on a clean checkout.

## Project structure

| Path | Purpose |
|---|---|
| `lib/config/` | API config, go_router routes, theme |
| `lib/core/` | Storage helper, validators (`Validators`), exceptions |
| `lib/data/models/` | User, pet, product, cart, order models |
| `lib/data/repositories/` | Auth, pet, product, cart and order repositories |
| `lib/data/services/api_service.dart` | Dio client with token interceptor and typed errors |
| `lib/providers/` | `ChangeNotifier` providers |
| `lib/presentation/screens/` | Auth, onboarding, home, products, cart, orders, profile |
| `lib/presentation/widgets/` | Shared buttons, fields, cards, loading/error widgets |
| `test/validators_test.dart` | Widget-test suite for the form validators |

## Validation and errors

- `lib/core/utils/validators.dart` centralises form rules used by the login and
  signup screens: email, password length, confirm-password match, name, optional
  Indian mobile number (accepted with or without `+91` and spaces/dashes) and a
  `normalisePhone` helper for storage.
- `lib/core/errors/exceptions.dart` defines `AppException`, `NetworkException`
  and `ServerException`. `ApiService` now throws those instead of generic
  `Exception('...')` and reads error messages from JSON maps, FastAPI-style
  `detail` fields or short plain-text bodies without crashing on unexpected shapes.

## Tests

```bash
flutter test test/validators_test.dart
```

If the Flutter SDK is not available, the pure-Dart validator file can be checked
directly with the Dart VM (`dart analyze lib/core/utils/validators.dart`). The
validator logic was verified with 30 assertions on Dart 3.14.5; the full Flutter
widget test suite has not been run in this environment (no Flutter SDK installed).

## Notes

- `lib/data/services/api_service.dart` attaches the saved token as
  `Authorization: Bearer <token>` on every request.
- Errors from `ApiService` propagate as `AppException` so screens can show the
  server's message; repositories wrap them with context (`Login failed: ...`).
- Placeholder/empty source files that are not referenced by the app remain in the
  tree for planned screens.
