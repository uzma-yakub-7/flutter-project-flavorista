# Flavorista - Restaurant & Menu Management Application (Flutter & Dart)

---

## Table of Contents
1. [Project Overview & Core Purpose](#1-project-overview--core-purpose)
2. [Similar vs. Dissimilar README.md Research & Architectural Comparison](#2-similar-vs-dissimilar-readmemd-research--architectural-comparison)
3. [Local E: Drive Project Directory & File Structure](#3-local-e-drive-project-directory--file-structure)
4. [Complete Flutter Widget Tree Diagram](#4-complete-flutter-widget-tree-diagram)
5. [Entity Relationship Diagram (ERD) & Data Model Schema](#5-entity-relationship-diagram-erd--data-model-schema)
6. [System Architecture & State Management Data Flow Diagram](#6-system-architecture--state-management-data-flow-diagram)
7. [Comprehensive Dart & Flutter Engineering Reference (Basic to Advanced)](#7-comprehensive-dart--flutter-engineering-reference-basic-to-advanced)
8. [Deep Architectural Comparisons (Versus Tables)](#8-deep-architectural-comparisons-versus-tables)
9. [Complete File-by-File Code Logic, Implementation & UI Walkthrough](#9-complete-file-by-file-code-logic-implementation--ui-walkthrough)
10. [Classroom Syllabus Alignment Matrix (All 10 Topics)](#10-classroom-syllabus-alignment-matrix-all-10-topics)
11. [Setup, Execution & Automated Unit Testing Guide](#11-setup-execution--automated-unit-testing-guide)
12. [Final Submission Summary & Known Limitations](#12-final-submission-summary--known-limitations)

---

## 1. Project Overview & Core Purpose

**Flavorista** is a full-featured, client-side **Flutter** and **Dart** restaurant discovery and menu management mobile and web application. Designed for seamless demonstration in **Visual Studio Code (VS Code)** and **Google Chrome**, Flavorista consolidates restaurant discovery, menu browsing, search and category filtering, cart item management, dynamic discount coupon validation (`FLAVOR10`, `STUDENT20`, `SEASON15`), checkout order creation, order history tracking, favorites persistence, dish star ratings and reviews, unread notification alerts, user profile editing, and Material 3 light/dark theme switching into a single cohesive codebase.

The application is engineered around a strict **two-layer separation of concerns**:
* **Presentation & User Interface (UI) Layer:** Built with custom Flutter screens, Material 3 `ThemeData` configurations, and modular, reusable `StatelessWidget` and `StatefulWidget` components (`FlavoristaLogo`, `SectionHeader`, `StatusChip`, `EmptyStateWidget`, `RestaurantCard`, `MenuItemCard`).
* **State Management & Local Persistence Layer:** Built with seven reactive `ChangeNotifier` state providers orchestrated by `MultiProvider`, structured Dart data models, a decoupled `MockDataService`, and asynchronous `SharedPreferences` local storage for persisting sessions, profile details, favorites, and theme preferences across reloads.

---

## 2. Similar vs. Dissimilar README.md Research & Architectural Comparison

### Research Findings Across GitHub Flutter Repositories
An analysis of open-source Flutter food ordering, restaurant POS, and e-commerce repositories reveals two distinct documentation and engineering patterns:

* **Similar Repositories (Client-Side Flutter UI & State Templates):**
  * Focus on cross-platform compilation (Web/Chrome, Android, iOS, Desktop) from a single Dart codebase.
  * Document exact SDK versions, `pubspec.yaml` dependencies (`provider`, `shared_preferences`), `flutter pub get`, `flutter run -d chrome`, and `flutter test` commands.
  * Provide clear folder breakdowns (`lib/models`, `lib/providers`, `lib/screens`, `lib/services`, `lib/theme`, `lib/widgets`, `test/`), ASCII widget trees, local Entity Relationship Diagrams, and coupon/cart calculation workflows.
* **Dissimilar Repositories (Full-Stack Cloud & Microservice Delivery Platforms):**
  * Rely on external backend servers, REST or GraphQL APIs, Firebase Authentication, Cloud Firestore, real-time WebSocket courier tracking, Google Maps SDK routing, push notification brokers (FCM), and Stripe/SSLCommerz payment webhooks.
  * Require `.env` secret keys, Docker containers, relational database migrations, and server deployment pipelines rather than self-contained in-memory services and `SharedPreferences`.

### Side-by-Side Comparison: Flavorista vs. Similar vs. Dissimilar Projects

| Dimension | Flavorista (This Project) | Similar Flutter UI Templates | Dissimilar Production Delivery Apps |
| :--- | :--- | :--- | :--- |
| **Primary Runtime** | Flutter Web (Chrome) & Mobile | Flutter Mobile / Web | iOS / Android + Cloud Servers |
| **State Management** | `Provider` (`MultiProvider` + 7 `ChangeNotifier`s) | `Provider`, `Riverpod`, or `setState` | `BLoC`, `Riverpod`, Redux + Remote Cache |
| **Data Source** | `MockDataService` (In-Memory Lists) | Local JSON / Static Dart Lists | Live REST / GraphQL APIs (`http` / `dio`) |
| **Persistence** | `SharedPreferences` (Key-Value Storage) | `SharedPreferences` or `Hive` | PostgreSQL / MongoDB / Cloud Firestore |
| **Authentication** | Form Validation + `AuthProvider` Session | Local Form Validation | OAuth2 / JWT / Firebase Auth |
| **Coupon Engine** | Live Validation (`FLAVOR10`, `STUDENT20`, `SEASON15`) | Basic Percentage Math | Server-Side Promo Microservice |
| **Testing** | Automated Unit Tests (`test/widget_test.dart`) | Basic Widget Smoke Tests | Unit, Integration & End-to-End CI/CD |

---

## 3. Local E: Drive Project Directory & File Structure

When extracted and opened locally on your PC inside **E: Drive** (`E:\flavorista\`), the complete project follows standard Flutter architectural conventions:

```text
E:lavorista|
+-- README.md                                  # Complete project documentation, diagrams & reference
+-- analysis_options.yaml                      # Dart static analyzer & flutter_lints rules
+-- pubspec.yaml                               # Project metadata, SDK constraints & dependencies
|
+-- lib|   +-- main.dart                              # App entry point, MultiProvider & named routes
|   |
|   +-- models|   |   +-- models.dart                        # Strongly-typed data models (9 domain entities)
|   |
|   +-- providers|   |   +-- auth_provider.dart                 # Login, register, profile & SharedPreferences session
|   |   +-- cart_provider.dart                 # Cart items, quantities, subtotal & coupon math
|   |   +-- favorite_provider.dart             # Set<String> favorite dish IDs & persistence
|   |   +-- notification_provider.dart         # Unread alert counter & notification feed
|   |   +-- order_provider.dart                # Order placement & chronological order history
|   |   +-- restaurant_provider.dart           # Restaurant/dish catalog, search, filter & reviews
|   |   +-- theme_provider.dart                # Light/Dark ThemeMode toggle & local persistence
|   |
|   +-- screens|   |   +-- splash_screen.dart                 # Animated 1.6s brand intro & session route guard
|   |   +-- login_screen.dart                  # Validated email/password login form
|   |   +-- register_screen.dart               # Validated account registration form
|   |   +-- main_shell_screen.dart             # AppBar badges + 4-tab NavigationBar shell
|   |   +-- home_screen.dart                   # Welcome hero banner, quick actions & restaurants
|   |   +-- menu_screen.dart                   # Live search bar + ChoiceChip category filtering
|   |   +-- restaurant_detail_screen.dart      # Restaurant banner & restaurant-specific menu
|   |   +-- menu_item_detail_screen.dart       # Dish details, star rating selector & review form
|   |   +-- cart_screen.dart                   # Quantity controls, coupon input & price breakdown
|   |   +-- checkout_screen.dart               # Delivery address, payment selector & AlertDialog
|   |   +-- orders_screen.dart                 # Order history cards with status chips
|   |   +-- favorites_screen.dart              # Saved favorite dishes list & empty state
|   |   +-- notifications_screen.dart          # Alert feed & mark-all-read action
|   |   +-- profile_screen.dart                # Dark mode switch, profile edit form & logout
|   |
|   +-- services|   |   +-- mock_data_service.dart             # Initial sample restaurants, dishes, reviews & coupons
|   |
|   +-- theme|   |   +-- app_theme.dart                     # Material 3 lightTheme & darkTheme color system
|   |
|   +-- widgets|       +-- flavorista_logo.dart               # Custom gradient coral-amber brand logo widget
|       +-- reusable_widgets.dart              # SectionHeader, StatusChip, EmptyState, Cards
|
+-- test    +-- widget_test.dart                       # Unit tests verifying CartProvider & STUDENT20 math
```

---

## 4. Complete Flutter Widget Tree Diagram

The runtime hierarchy below illustrates how **Flavorista** mounts providers at the root, applies reactive theming via `Consumer<ThemeProvider>`, and organizes screens, scaffolds, and reusable child widgets:

```text
main()
 |
 +-- FlavoristaApp (StatelessWidget)
      |
      +-- MultiProvider
           |-- ChangeNotifierProvider<ThemeProvider>
           |-- ChangeNotifierProvider<AuthProvider>
           |-- ChangeNotifierProvider<RestaurantProvider>
           |-- ChangeNotifierProvider<CartProvider>
           |-- ChangeNotifierProvider<OrderProvider>
           |-- ChangeNotifierProvider<FavoriteProvider>
           |-- ChangeNotifierProvider<NotificationProvider>
           |
           +-- Consumer<ThemeProvider>
                |
                +-- MaterialApp (title: 'Flavorista', theme, darkTheme, themeMode, routes)
                     |
                     +-- [Route '/splash'] ---> SplashScreen (StatefulWidget)
                     |                           +-- Scaffold -> Center -> Column
                     |                                +-- FlavoristaLogo
                     |                                +-- Text & CircularProgressIndicator
                     |
                     +-- [Route '/login'] ----> LoginScreen (StatefulWidget)
                     |                           +-- Scaffold -> SingleChildScrollView -> Form
                     |                                +-- FlavoristaLogo
                     |                                +-- TextFormField (Email) & TextFormField (Password)
                     |                                +-- ElevatedButton (Sign In) & TextButton (Register)
                     |
                     +-- [Route '/register'] -> RegisterScreen (StatefulWidget)
                     |                           +-- Scaffold -> SingleChildScrollView -> Form
                     |                                +-- TextFormField (Name, Email, Phone, Address, Password)
                     |                                +-- ElevatedButton (Create Account)
                     |
                     +-- [Route '/home'] -----> MainShellScreen (StatefulWidget)
                          |
                          +-- Scaffold
                               |
                               +-- AppBar
                               |    |-- Title: FlavoristaLogo / App Name
                               |    +-- Actions:
                               |         |-- IconButton + Badge (Notifications -> '/notifications')
                               |         |-- IconButton (Orders -> '/orders')
                               |         +-- IconButton + Badge (Cart -> '/cart')
                               |
                               +-- Body (_pages[_currentIndex])
                               |    |
                               |    +-- [Tab 0] HomeScreen (StatelessWidget)
                               |    |    +-- ListView
                               |    |         |-- Container (Coral Gradient Welcome Banner)
                               |    |         |-- Row (Quick Action Buttons: Cart & Orders)
                               |    |         |-- SectionHeader ("Featured Restaurants")
                               |    |         +-- RestaurantCard (xN) ---> RestaurantDetailScreen
                               |    |
                               |    +-- [Tab 1] MenuScreen (StatelessWidget)
                               |    |    +-- Column
                               |    |         |-- TextField (Live Keyword Search)
                               |    |         |-- SizedBox -> ListView (Horizontal ChoiceChips)
                               |    |         +-- Expanded -> ListView.builder
                               |    |              +-- MenuItemCard (xN) ---> MenuItemDetailScreen
                               |    |
                               |    +-- [Tab 2] FavoritesScreen (StatelessWidget)
                               |    |    +-- EmptyStateWidget OR ListView.builder (MenuItemCard)
                               |    |
                               |    +-- [Tab 3] ProfileScreen (StatefulWidget)
                               |         +-- ListView
                               |              |-- Card -> SwitchListTile (Dark Mode Theme)
                               |              |-- Form (Name, Phone, Address TextFormFields)
                               |              +-- OutlinedButton (Logout -> '/login')
                               |
                               +-- BottomNavigationBar (NavigationBar)
                                    |-- NavigationDestination (Home)
                                    |-- NavigationDestination (Menu)
                                    |-- NavigationDestination (Favorites)
                                    +-- NavigationDestination (Profile)
```

---

## 5. Entity Relationship Diagram (ERD) & Data Model Schema

Although Flavorista runs locally using in-memory lists and `SharedPreferences`, its 9 Dart classes in `lib/models/models.dart` follow a clean relational schema:

```text
+-----------------------+          +---------------------------+
|      UserModel        |          |       OrderModel          |
+-----------------------+          +---------------------------+
| PK id: String         | 1      * | PK id: String             |
|    name: String       |----------|    customerName: String   |
|    email: String      |  places  |    deliveryAddress: String|
|    phone: String      |          |    paymentMethod: String  |
|    address: String    |          |    subtotal: double         |
+-----------------------+          |    discountAmount: double   |
                                   |    finalTotal: double       |
                                   |    itemCount: int           |
                                   |    status: String           |
                                   |    createdAt: DateTime      |
                                   +---------------------------+

+-----------------------+          +---------------------------+
|     Restaurant        |          |         MenuItem          |
+-----------------------+          +---------------------------+
| PK id: String         | 1      * | PK id: String             |
|    name: String       |----------| FK restaurantId: String     |
|    cuisine: String    |  offers  |    name: String           |
|    rating: double     |          |    categoryName: String     |
|    deliveryTime:String|          |    price: double            |
|    description: String|          |    rating: double           |
|    isFeatured: bool   |          |    description: String      |
+-----------------------+          +---------------------------+
                                     | 1          | 1          | 1
                                     |            |            |
            +------------------------+            |            +------------------------+
            | *                                   | *                                   | *
+-----------------------+          +---------------------------+          +---------------------------+
|     ReviewModel       |          |         CartItem          |          |    FavoriteProvider       |
+-----------------------+          +---------------------------+          +---------------------------+
| PK id: String         |          | FK menuItem: MenuItem     |          | PK favoriteIds: Set<String|
| FK menuItemId: String |          |    restaurantName: String |          |    (Saved in SharedPrefs) |
|    userName: String   |          |    quantity: int            |          +---------------------------+
|    rating: double     |          +---------------------------+
|    comment: String    |                        |
|    createdAt: DateTime|                        | applies
+-----------------------+                        v 0..1
                                   +---------------------------+          +---------------------------+
+-----------------------+          |          Coupon           |          |     AppNotification       |
|    CategoryModel      |          +---------------------------+          +---------------------------+
+-----------------------+          | PK code: String           |          | PK id: String             |
| PK id: String         |          |    description: String    |          |    title: String          |
|    name: String       |          |    discountPercent: double|          |    body: String           |
+-----------------------+          |    minOrderAmount: double |          |    timeLabel: String      |
                                   +---------------------------+          |    isRead: bool           |
                                                                          +---------------------------+
```

---

## 6. System Architecture & State Management Data Flow Diagram

```text
+-----------------------------------------------------------------------------------+
|                        UI LAYER (Flutter Screens & Widgets)                       |
|  Splash | Login | Register | Home | Menu | Details | Cart | Checkout | Profile    |
+-----------------------------------------------------------------------------------+
         |                                                         ^
         | 1. User Action / Event                                  | 4. Reactive Rebuild
         | (context.read<Provider>().method())                     | (context.watch / Consumer)
         v                                                         |
+-----------------------------------------------------------------------------------+
|                   STATE MANAGEMENT LAYER (7 ChangeNotifier Providers)             |
|  ThemeProvider | AuthProvider | RestaurantProvider | CartProvider | OrderProvider |
|                 FavoriteProvider | NotificationProvider                           |
+-----------------------------------------------------------------------------------+
         |                                                         |
         | 2. Read/Seed Initial Data                               | 3. Async Persistence
         v                                                         v
+--------------------------------------+     +--------------------------------------+
|          MockDataService             |     |          SharedPreferences           |
| (In-Memory Restaurants, Dishes,      |     | (Browser LocalStorage / Device Disk: |
|  Coupons, Initial Orders & Alerts)   |     |  isLoggedIn, user profile, darkMode, |
+--------------------------------------+     |  favoriteIds List<String>)           |
                                             +--------------------------------------+
```

---

## 7. Comprehensive Dart & Flutter Engineering Reference (Basic to Advanced)

### A. Dart Language Fundamentals (Basic to Advanced)
* **Dart Runtime & Compilation:** Dart is a strongly-typed, null-safe, object-oriented programming language developed by Google. It supports **Just-In-Time (JIT)** compilation during development (enabling sub-second Stateful Hot Reload) and **Ahead-Of-Time (AOT)** compilation into native machine code or optimized JavaScript/WebAssembly for production deployment in Chrome, Android, and iOS.
* **Sound Null Safety (`?`, `!`, `late`, `??`):** Variables cannot be `null` unless explicitly declared nullable with `?` (e.g., `Coupon? _appliedCoupon`). The null-coalescing operator `??` provides safe fallback values (`value ?? ''`), while the null-assertion operator `!` asserts non-nullability after validation checks (`_formKey.currentState!.validate()`).
* **Collections & Functional Iterables (`List`, `Set`, `Map`):**
  * `List<T>` stores ordered elements (used for `_menuItems`, `_orders`, and `CartItem` lists).
  * `Set<String>` stores unique unordered elements with $O(1)$ lookup speed (used in `FavoriteProvider` so a dish cannot be favorited twice).
  * `Map<String, dynamic>` stores key-value pairs (used in JSON serialization/deserialization and named route tables).
  * Functional methods like `.where()`, `.map()`, `.firstWhere()`, `.fold()`, and `.toList()` transform collections declaratively without verbose loops.
* **Object-Oriented & Modern Dart Features:**
  * `const` constructors create compile-time canonical instances, reducing memory allocation and widget rebuild overhead.
  * Cascade notation (`..`) chains method calls on the same object (`ThemeProvider()..loadTheme()`).
  * Getters (`double get subtotal`, `int get unreadCount`) compute derived state dynamically without storing redundant variables.
* **Single-Threaded Event Loop & Asynchronous Programming (`Future`, `async`, `await`, `try-catch`):**
  * Dart executes code on a single main isolate using an **Event Loop** (Microtask Queue + Event Queue).
  * `Future<T>` represents a value or error that will become available later. Marking a function `async` allows using `await` to suspend execution of that function without blocking the UI thread, ensuring 60/120 FPS animations continue uninterrupted.
  * `try { ... } catch (e) { ... } finally { ... }` traps asynchronous exceptions (such as storage or network errors) and resets loading flags safely.

### B. Flutter Framework Architecture (Basic to Advanced)
* **Everything is a Widget (Three-Tree Architecture):**
  * **Widget Tree:** Immutable configuration blueprints written by the developer (`StatelessWidget` and `StatefulWidget`).
  * **Element Tree:** Mutable runtime instances created by Flutter that manage widget lifecycle, hold `BuildContext`, and compare old vs. new widgets (`canUpdate`) to minimize screen redraws.
  * **RenderObject Tree:** Low-level layout, constraint-solving, painting, and hit-testing engine (`Constraints go down, sizes go up, parent sets position`).
* **Widget Lifecycle (`StatefulWidget`):**
  1. `createState()` creates the persistent `State` object.
  2. `initState()` runs once when inserted into the tree (ideal for starting `Timer`s or loading initial data).
  3. `didChangeDependencies()` runs when inherited dependencies (like `Provider` or `Theme`) change.
  4. `build(BuildContext context)` constructs the UI subtree whenever `setState()` or a listened `Provider` updates.
  5. `mounted` boolean indicates whether the `State` object is still active in the tree (vital to check after `await` calls).
  6. `dispose()` runs permanently when removed from the tree to release `TextEditingController`s and timers, preventing memory leaks.
* **Core UI & Layout Widgets:**
  * Structural: `MaterialApp`, `Scaffold`, `AppBar`, `NavigationBar`, `SingleChildScrollView`, `ListView`, `ListView.builder`.
  * Layout & Alignment: `Container`, `SizedBox`, `Padding`, `Center`, `Row`, `Column`, `Expanded`, `Flexible`, `MainAxisAlignment`, `CrossAxisAlignment`, `Alignment`.
  * Interactive & Display: `Text`, `Icon`, `Image`, `Card`, `ListTile`, `Badge`, `ChoiceChip`, `ElevatedButton`, `OutlinedButton`, `TextButton`, `IconButton`, `FloatingActionButton`, `SwitchListTile`, `AlertDialog`, `SnackBar`.
* **Forms & Validation:**
  * `Form` paired with `GlobalKey<FormState>` coordinates multiple `TextFormField` widgets.
  * `TextEditingController` reads and clears user input programmatically.
  * `validator` callbacks inspect input strings (including Regular Expressions / Regex patterns for email and phone formats) and display red error messages directly beneath invalid fields.
* **Navigation & Routing:**
  * `Navigator` manages a LIFO (Last-In, First-Out) stack of `Route` screens.
  * `Navigator.push()` pushes a detail screen onto the stack; `Navigator.pop()` dismisses the top screen or dialog; `Navigator.pushReplacementNamed()` replaces the current screen (used on `SplashScreen` and `LoginScreen` so pressing Back does not return to splash/login).
* **Networking, REST APIs, JSON & CRUD Concepts:**
  * Client-Server communication uses HTTP methods mapped directly to **CRUD**: `POST` (Create), `GET` (Read), `PUT`/`PATCH` (Update), and `DELETE` (Delete).
  * HTTP headers (`Content-Type: application/json`) and status codes (`200 OK`, `201 Created`, `400 Bad Request`, `401 Unauthorized`, `404 Not Found`, `500 Server Error`) govern request/response contracts.
  * `jsonDecode()` converts raw JSON response strings into Dart `Map<String, dynamic>` or `List` structures, while `jsonEncode()` serializes Dart maps into JSON strings. `FutureBuilder` and `ListView.builder` render asynchronous lists cleanly.

---

## 8. Deep Architectural Comparisons (Versus Tables)

### 1. Dart vs. Flutter
| Feature | Dart | Flutter |
| :--- | :--- | :--- |
| **What It Is** | General-purpose programming language | Cross-platform UI software development toolkit |
| **Role in Flavorista** | Variables, classes, async/await, coupon math, collections | Widgets, Material 3 themes, screens, navigation, rendering |
| **Compilation** | Compiles to native ARM/x64 or JavaScript/Wasm | Uses Dart + Skia/Impeller graphics engine to draw pixels |

### 2. `StatelessWidget` vs. `StatefulWidget`
| Feature | `StatelessWidget` | `StatefulWidget` |
| :--- | :--- | :--- |
| **Mutability** | Completely immutable once built | Holds mutable state inside a separate `State<T>` object |
| **Rebuild Trigger** | Parent rebuilds with new constructor args or `Provider` notifies | Internal `setState()` call, parent rebuild, or `Provider` update |
| **Flavorista Examples** | `FlavoristaLogo`, `HomeScreen`, `MenuScreen`, `RestaurantCard` | `SplashScreen`, `LoginScreen`, `MainShellScreen`, `ProfileScreen` |

### 3. `Container` vs. `SizedBox`
| Feature | `Container` | `SizedBox` |
| :--- | :--- | :--- |
| **Capabilities** | Padding, margin, color, border, gradient, shadow, alignment | Fixed `width`, `height`, or empty spacing between widgets |
| **Performance** | Composes multiple internal widgets; cannot be `const` with decoration | Lightweight single `RenderConstrainedBox`; supports `const` |
| **Flavorista Usage** | Gradient welcome banners, rounded logo boxes, styled cards | Vertical/horizontal gaps (`const SizedBox(height: 16)`) |

### 4. `TextField` vs. `TextFormField`
| Feature | `TextField` | `TextFormField` |
| :--- | :--- | :--- |
| **Form Integration** | Standalone input widget; no built-in `Form` connection | Wraps `TextField` and connects to an ancestor `Form` widget |
| **Validation** | Manual error string state management required | Built-in `validator` callback triggered by `_formKey.currentState!.validate()` |
| **Flavorista Usage** | Live keyword search bar in `MenuScreen` | Email, password, name, phone, address & review inputs |

### 5. `context.watch<T>()` vs. `context.read<T>()` vs. `Consumer<T>`
| Feature | `context.watch<T>()` | `context.read<T>()` | `Consumer<T>` |
| :--- | :--- | :--- | :--- |
| **Listens to Changes?** | Yes — rebuilds the entire `build()` method | No — one-time read without subscribing | Yes — rebuilds only its `builder` subtree |
| **Where to Use** | Inside `build()` to display dynamic state | Inside `onPressed` / button callbacks | Deep inside large `build()` methods to optimize speed |
| **Flavorista Usage** | Reading cart count, filtered dishes, favorites | Calling `login()`, `addToCart()`, `placeOrder()` | Wrapping `MaterialApp` in `main.dart` for `ThemeProvider` |

### 6. Synchronous vs. Asynchronous Programming
| Feature | Synchronous Execution | Asynchronous Execution (`Future`, `async`, `await`) |
| :--- | :--- | :--- |
| **Execution Flow** | Blocks the current thread until the operation finishes | Suspends only the `async` function; UI thread keeps rendering |
| **Risk** | Heavy I/O freezes frames (jank) in Chrome/mobile | Requires `try/catch`, loading states, and `mounted` checks |
| **Flavorista Usage** | Coupon percentage calculation, search string filtering | `SharedPreferences.getInstance()`, `SplashScreen` `Timer` |

### 7. Server REST API Data vs. Local `SharedPreferences` Storage
| Feature | Server REST API (`http` + JSON) | Local Storage (`SharedPreferences`) |
| :--- | :--- | :--- |
| **Storage Location** | Remote cloud database accessible across all devices | Device disk / Chrome browser `localStorage` |
| **Data Format** | JSON strings parsed via `jsonDecode()` / `jsonEncode()` | Primitive key-value pairs (`bool`, `String`, `int`, `double`, `List<String>`) |
| **Flavorista Usage** | Simulated via `MockDataService` for instant offline demo | Persists `isLoggedIn`, user profile, `isDarkMode`, and `favoriteIds` |

---

## 9. Complete File-by-File Code Logic, Implementation & UI Walkthrough

### 1. Project Setup & Entry (`pubspec.yaml` & `lib/main.dart`)
* **Code Logic & Why It Exists:** `pubspec.yaml` declares `provider` and `shared_preferences`. In `lib/main.dart`, `MultiProvider` registers seven `ChangeNotifierProvider` instances (`ThemeProvider`, `AuthProvider`, `RestaurantProvider`, `CartProvider`, `OrderProvider`, `FavoriteProvider`, `NotificationProvider`) using cascade calls (`..loadTheme()`, `..loadSession()`, `..loadInitialData()`), and `Consumer<ThemeProvider>` wraps `MaterialApp` with named routes (`/splash`, `/login`, `/register`, `/home`, `/cart`, `/checkout`, `/orders`, `/notifications`).
* **What It Shows in Chrome:** Launches the application cleanly on `/splash`, keeps top app bar badges and user state synchronized across every page, and repaints the entire interface immediately when Dark Mode is toggled.

### 2. Visual Identity & Theme System (`lib/theme/app_theme.dart` & `lib/widgets/flavorista_logo.dart`)
* **Code Logic & Why It Exists:** `app_theme.dart` defines `primaryCoral` (`#FF5A36`), `secondaryAmber` (`#FFA826`), `accentMint` (`#16A34A`), and `espressoDark` (`#1F1612`) across Material 3 `lightTheme` and `darkTheme`. `FlavoristaLogo` renders a coral-to-amber gradient rounded square with a mint accent dot and bold `FLAVORISTA` wordmark.
* **What It Shows in Chrome:** Displays consistent coral buttons, amber highlights, mint status indicators, and crisp dark/light contrast across all 14 screens.

### 3. Data Models & Sample Catalog (`lib/models/models.dart` & `lib/services/mock_data_service.dart`)
* **Code Logic & Why It Exists:** `models.dart` defines 9 immutable/structured models (`UserModel`, `CategoryModel`, `Restaurant`, `MenuItem`, `CartItem`, `Coupon`, `OrderModel`, `ReviewModel`, `AppNotification`). `MockDataService` provides sample restaurants, dishes, reviews, notifications, and three discount coupons (`FLAVOR10` for 10% off, `STUDENT20` for 20% off, `SEASON15` for 15% off).
* **What It Shows in Chrome:** Populates featured restaurants, dish prices, ratings, and coupon chips immediately in Chrome without requiring a live external server.

### 4. Authentication & Local Session Persistence (`lib/providers/auth_provider.dart`, `lib/screens/login_screen.dart`, `lib/screens/register_screen.dart`)
* **Code Logic & Why It Exists:** `Form` widgets with `GlobalKey<FormState>` and `TextFormField` `validator` functions verify non-empty fields, valid email syntax, phone length, and 6-character minimum passwords before invoking `AuthProvider.login()` or `AuthProvider.register()`, which persists credentials and session flags asynchronously in `SharedPreferences`. Controllers are properly disposed in `dispose()`.
* **What It Shows in Chrome:** Displays red inline validation alerts when fields are empty or passwords are too short, toggles password visibility with an eye icon, and navigates into `/home` upon valid submission.

### 5. Navigation Shell & Landing Overview (`lib/screens/splash_screen.dart`, `lib/screens/main_shell_screen.dart`, `lib/screens/home_screen.dart`)
* **Code Logic & Why It Exists:** `SplashScreen` runs a 1.6-second `Timer` inside `initState()`, checks `if (!mounted) return;`, and routes via `Navigator.pushReplacementNamed()` to `/home` or `/login`. `MainShellScreen` manages `_currentIndex` via `setState()` across four `NavigationBar` tabs (`Home`, `Menu`, `Favorites`, `Profile`) while displaying live `Badge` counters in the top `AppBar`.
* **What It Shows in Chrome:** Displays the animated splash screen, top notification/order/cart icon bar with live badge counts, a coral gradient welcome banner, quick action buttons, and featured restaurant cards.

### 6. Menu Filtering, Cart Math & Coupon Validation (`lib/providers/restaurant_provider.dart`, `lib/providers/cart_provider.dart`, `lib/screens/menu_screen.dart`, `lib/screens/cart_screen.dart`)
* **Code Logic & Why It Exists:** `RestaurantProvider.filteredMenuItems` filters dishes simultaneously by `_selectedCategory` and lowercase `_searchQuery`. `CartProvider` computes `subtotal`, `discountAmount`, and `finalTotal`, validating coupon codes and minimum order thresholds (`minOrderAmount`) and automatically clearing an applied coupon if `decrementQuantity()` drops the subtotal below the threshold.
* **What It Shows in Chrome:** Filters dishes live as you type in the search bar or tap `ChoiceChip` categories, updates `+`/`-` item quantities, displays red minimum-order alerts or green discount confirmations, and recalculates payable totals in real time.

### 7. Detail Screens, Checkout, Orders, Favorites, Notifications, Profile & Testing
* **Code Logic & Why It Exists:**
  * `RestaurantDetailScreen` & `MenuItemDetailScreen`: Display restaurant menus, dish details, and a validated review form calling `RestaurantProvider.addReview()`.
  * `CheckoutScreen`: Validates delivery details, creates an `OrderModel` in `OrderProvider`, triggers an unread alert in `NotificationProvider`, clears `CartProvider`, and presents a non-dismissible `AlertDialog`.
  * `OrdersScreen`, `FavoritesScreen`, & `NotificationsScreen`: Render live lists with `EmptyStateWidget` fallbacks and `Set<String>` favorite persistence in `FavoriteProvider`.
  * `ProfileScreen`: Toggles `ThemeProvider` Dark Mode (`SwitchListTile`), updates user profile info in `SharedPreferences`, and logs out cleanly.
  * `test/widget_test.dart`: Runs automated `expect()` assertions confirming that a $20.00 cart item with `STUDENT20` produces a $4.00 discount and $16.00 final total.

---

## 10. Classroom Syllabus Alignment Matrix (All 10 Topics)

| # | Classroom Syllabus Topic | Exact Implementation in Flavorista |
| :--- | :--- | :--- |
| **1** | **Flutter Fundamentals** | `MaterialApp`, `Scaffold`, `Widget Tree`, `StatelessWidget` (`RestaurantCard`), `StatefulWidget` (`LoginScreen`, `MainShellScreen`), `createState()`, `setState()` |
| **2** | **UI & Layout Widgets** | `Text`, `Container`, `Row`, `Column`, `Center`, `Padding`, `SizedBox`, `Icon`, `Card`, `ListTile`, `Alignment`, `MainAxisAlignment`, `CrossAxisAlignment`, `ElevatedButton`, `IconButton` |
| **3** | **User Input & Forms** | `TextField` (Menu search), `TextFormField`, `TextEditingController`, `Form`, `GlobalKey<FormState>`, `validator` functions, Regex/pattern checks, `dispose()` |
| **4** | **Lifecycle & Navigation** | `initState()`, `dispose()`, `mounted` check in `SplashScreen`, `Navigator.push()`, `Navigator.pop()`, `Navigator.pushReplacementNamed()`, named `Routes` in `main.dart` |
| **5** | **Asynchronous Programming** | `Future`, `async`, `await` in `SharedPreferences` loaders (`AuthProvider`, `ThemeProvider`, `FavoriteProvider`), loading indicators & safe state checks |
| **6** | **API & Networking Concepts** | Decoupled `MockDataService` service-layer architecture designed to swap cleanly with REST endpoints (`GET`, `POST`, `PUT`, `PATCH`, `DELETE`, JSON headers & status codes) |
| **7** | **JSON & Data Handling** | Strongly-typed `Map`/`List` domain models in `lib/models/models.dart` (`UserModel`, `Restaurant`, `MenuItem`, `OrderModel`, `Coupon`, `ReviewModel`) |
| **8** | **API Integration Patterns** | Reactive list rendering via `ListView` and `ListView.builder` across `HomeScreen`, `MenuScreen`, `OrdersScreen`, `FavoritesScreen`, and `NotificationsScreen` |
| **9** | **CRUD Operations & Local Storage** | Full local **CRUD** (Create orders/reviews, Read catalog, Update quantities/profile, Delete cart items/favorites), `AlertDialog` (Checkout), `SnackBar` (Feedback), `SharedPreferences`, `reusable_widgets.dart` |
| **10** | **State Management with Provider** | `MultiProvider` registering 7 `ChangeNotifier` providers (`Theme`, `Auth`, `Restaurant`, `Cart`, `Order`, `Favorite`, `Notification`), `Consumer`, `context.watch()`, `context.read()` |

---

## 11. Setup, Execution & Automated Unit Testing Guide

### Prerequisites
* **Flutter SDK** (`>=3.0.0 <4.0.0`) installed and added to system `PATH`
* **Visual Studio Code** with the official **Flutter** and **Dart** extensions
* **Google Chrome** browser for Flutter Web UI execution

### Running the Application Locally (`E:lavorista\`)
1. Open **Visual Studio Code** and open the local project folder (`E:lavorista\`).
2. Open the integrated PowerShell terminal (`Ctrl + Shift + P` -> `Terminal: Create New Terminal`).
3. Fetch packages and launch Flavorista in Google Chrome:

```powershell
flutter pub get
flutter run -d chrome
```

### Running Automated Unit Tests
Verify cart subtotal, `STUDENT20` coupon percentage calculation, and final payable total:

```powershell
flutter test
```

---

## 12. Final Submission Summary & Known Limitations

### Final Functionality Summary
Flavorista is a Flutter restaurant and menu management application that lets users browse featured restaurants, filter dishes by category or search keyword, save favorites, apply discount coupons (`FLAVOR10`, `STUDENT20`, `SEASON15`), manage a shopping cart, place orders, post star ratings and reviews, and view notifications. The user interface uses Material 3 light and dark themes built around the Flavorista logo colors along with reusable cards, badges, bottom tab navigation, and top action icons for notifications, orders, and the cart. State management is handled through seven `Provider` classes paired with `SharedPreferences` for saving theme mode, user session and profile details, and favorite lists locally. Since the first phase, the app has combined all 14 screens, coupon minimum-order validation, checkout order creation with confirmation dialogs, notification badges, and a cart discount unit test into one organized project.

### Known Limitations
* **Local In-Memory Data:** Restaurant catalogs, newly placed orders, submitted reviews, and notifications operate using `MockDataService` in memory and `SharedPreferences` on the client device rather than a live remote backend server or cloud database.
* **Submission Placeholders:** Replace placeholder GitHub repository and demo video URLs with your live submission links prior to final upload.
