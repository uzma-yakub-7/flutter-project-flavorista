# Flavorista

Flavorista is a Flutter restaurant and menu management application built to demonstrate screen navigation, form validation, Provider state management, SharedPreferences local storage, and reusable UI widgets across mobile and web views. It lets users browse restaurants, filter dishes by category or search keyword, adjust cart quantities, validate discount coupons, place orders, manage favorites, submit reviews, read notifications, update profile details, and switch between light and dark themes.

## Similar vs. Dissimilar README Research

Similar Flutter food ordering and restaurant repositories typically document setup commands (`flutter pub get`, `flutter run`), app structure under `lib/`, menu filtering, cart and checkout flows, and light or dark theming.

Dissimilar production food delivery repositories often focus on remote REST or GraphQL APIs, Firebase authentication, live courier maps, real payment gateways, or backend server deployment, whereas Flavorista uses local mock data (`MockDataService`), `Provider` classes (`ChangeNotifier`), and `SharedPreferences` local persistence.

## Project Structure

* `pubspec.yaml` and `analysis_options.yaml`: Declare Flutter SDK constraints, `provider`, `shared_preferences`, and lint rules.
* `lib/main.dart`: Sets up `MultiProvider`, listens to `ThemeProvider`, and registers named routes.
* `lib/theme/app_theme.dart`: Defines Material 3 light and dark themes using Flavorista's coral, amber, mint, and espresso palette.
* `lib/models/models.dart` and `lib/services/mock_data_service.dart`: Define data models and local sample data, including `FLAVOR10`, `STUDENT20`, and `SEASON15` coupons.
* `lib/providers/`: Houses `AuthProvider`, `ThemeProvider`, `RestaurantProvider`, `CartProvider`, `OrderProvider`, `FavoriteProvider`, and `NotificationProvider`.
* `lib/widgets/`: Houses `FlavoristaLogo` and reusable UI widgets (`SectionHeader`, `StatusChip`, `EmptyStateWidget`, `RestaurantCard`, `MenuItemCard`).
* `lib/screens/`: Houses splash, login, register, main shell, home, restaurant detail, menu, menu item detail, cart, checkout, orders, favorites, notifications, and profile screens.
* `test/widget_test.dart`: Tests `CartProvider` subtotal, `STUDENT20` discount, and final total calculations.

## Setup and Run Commands

1. Extract `flavorista_full_project.zip` and open the `flavorista` folder in Visual Studio Code.
2. Open a terminal in VS Code and run:

```powershell
flutter pub get
flutter run -d chrome
```

3. Run unit tests with:

```powershell
flutter test
```
