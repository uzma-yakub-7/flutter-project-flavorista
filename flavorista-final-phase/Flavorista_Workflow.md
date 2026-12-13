# FLAVORISTA — SYSTEM ARCHITECTURE & COMPLETE APP FLOWCHARTS

> **Visual Flowchart Reference:** Rectangular Nodes (`+---+`), Left-Side UI / Navigation Actions, Downward Flow Arrows (`|`, `v`), Right-Side Backend / State / Storage Operations (`SharedPreferences` & `MockDataService` — **Zero SQLite / Zero Remote HTTP**), and `[ NO ]` / `[ YES ]` Decision Branches.

---

## 1. Flavorista 3-Tier System Architecture Flowchart

Flavorista runs as a client-side Flutter application (Chrome Web / Android / iOS). Left labels show UI interactions; right labels show the underlying Dart state, in-memory `MockDataService`, and `SharedPreferences` operations (no SQLite or remote HTTPS servers are used).

```text
                    +-------------------------------------------------------------------+
                    |                  TIER 1: PRESENTATION & UI LAYER                  |
                    |  14 Flutter Screens + 6 Reusable Widgets + Material 3 Theme       |
                    |  (Coral #FF5A36, Amber #FFA826, Mint #16A34A)                     |
                    +-------------------------------------------------------------------+
                                                      ^
                                                      |
   LEFT (UI -> State): User Tap / Form Submit         |         RIGHT (State -> UI): Reactive Rebuild
   context.read<Provider>().method()                  |         notifyListeners() -> Consumer / context.watch()
                                                      |
                                                      v
                    +-------------------------------------------------------------------+
                    |            TIER 2: REACTIVE STATE MANAGEMENT LAYER              |
                    |  MultiProvider: ThemeProvider | AuthProvider | RestaurantProvider |
                    |  CartProvider | OrderProvider | FavoriteProvider |                |
                    |  NotificationProvider                                             |
                    +-------------------------------------------------------------------+
                                                      ^
                                                      |
   LEFT (Catalog Query): In-Memory Lists              |         RIGHT (Disk / localStorage I/O): Async Future
   Synchronous filter & coupon math (No HTTP)         |         SharedPreferences.getInstance() (No SQLite)
                                                      |
                                                      v
         +-------------------------------------+             +-----------------------------------------+
         |     TIER 3A: MockDataService (RAM)  |             | TIER 3B: SharedPreferences (Local Disk) |
         | 3 Restaurants, 7 Dishes, 3 Coupons  |             | flavorista_logged_in, User Profile,     |
         | (FLAVOR10, STUDENT20, SEASON15),    |             | flavorista_dark_mode, Favorite ID Lists |
         | Reviews & Alerts                    |             |                                         |
         +-------------------------------------+             +-----------------------------------------+
```

---

## 2. Combined End-to-End Full Web App Flowchart (Splash to Post-Order)

Follow from top to bottom: each rectangular box represents a screen or decision gate, the left side of each downward arrow shows the UI/navigation action, and the right side shows what executes in the backend/state/persistence layer.

```text
                    +-------------------------------------------------------------------+
                    |                   START: SplashScreen (/splash)                   |
                    |  Animated FlavoristaLogo + CircularProgressIndicator (1.6s Timer) |
                    +-------------------------------------------------------------------+
                                                      |
   LEFT (UI): 1.6s Splash Timer Completes             |         RIGHT (Backend/Storage): Async Boot Load
   Checks mounted state before routing                |         SharedPreferences.getInstance() reads login,
                                                      |         profile, dark mode & favorites (No HTTP/SQLite)
                                                      v
                    +===================================================================+
                    |           DECISION: Is AuthProvider.isLoggedIn == true?           |
                    |                 Session Guard Check in SplashScreen               |
                    +===================================================================+
                                    /                                   \
                                   /                                     \
        [ NO ] User Not Logged In                                         [ YES ] Saved Session Found
        Navigator.pushReplacementNamed('/login')                          Navigator.pushReplacementNamed('/home')
                  |                                                                 |
                  v                                                                 v
+---------------------------------------------------+             +---------------------------------------------------+
|  LoginScreen (/login) <-> RegisterScreen          |             |            Direct Authenticated Entry             |
|  Form(GlobalKey) validates Email, Phone,          |             |  Hydrates UserModel from SharedPreferences        |
|  Password >= 6 chars                              |             |  Skips Login/Signup screens                       |
|  Backend: AuthProvider writes UserModel to        |             |                                                   |
|  SharedPreferences                                |             |                                                   |
+---------------------------------------------------+             +---------------------------------------------------+
                  |                                                                 |
                  v                                                                 v
       Auth Success -> Merge to MainShell                                Direct Session -> Merge to MainShell
                                   \                                     /
                                    \                                   /
                                     v                                 v
                    +-------------------------------------------------------------------+
                    |           MainShellScreen (/home) — 4-Tab Navigation Hub          |
                    |  Bottom Tabs: [0] Home | [1] Menu | [2] Favorites | [3] Profile   |
                    |  + Top AppBar Live Badges                                         |
                    +-------------------------------------------------------------------+
                                                      |
   LEFT (UI): Browse Restaurants & Tap Dish / Search  |         RIGHT (Backend/State): In-Memory Catalog Query
   HomeScreen -> MenuScreen / RestaurantDetailScreen  |         RestaurantProvider filters MockDataService lists
                                                      |         by keyword & ChoiceChip category
                                                      v
                    +-------------------------------------------------------------------+
                    |              MenuItemDetailScreen & Dish Discovery                |
                    |  Inspect Price, Dietary Tag (Veg/Non-Veg), Reviews &              |
                    |  Tap 'Add to Cart'                                                |
                    +-------------------------------------------------------------------+
                                                      |
   LEFT (UI): Tap 'Add to Cart' -> Open Cart (/cart)  |         RIGHT (Backend/State): Cart Mutation in RAM
   AppBar Cart Badge increments live                  |         CartProvider.addItem() appends/increments
                                                      |         CartItem -> notifyListeners()
                                                      v
                    +-------------------------------------------------------------------+
                    |           CartScreen (/cart) — Quantity & Coupon Engine           |
                    |  Adjust +/- Qty & Apply Promo Code:                               |
                    |  FLAVOR10 (10%) | STUDENT20 (20%) | SEASON15 (15%)                |
                    +-------------------------------------------------------------------+
                                                      |
   LEFT (UI): Tap 'Apply' Coupon ->                   |         RIGHT (Backend/State): Coupon Validation Math
   Tap 'Proceed to Checkout'                          |         CartProvider checks code in MockDataService &
   Navigator.pushNamed('/checkout')                   |         verifies subtotal >= minOrderAmount
                                                      v
                    +===================================================================+
                    |       DECISION: Is Checkout Form Valid & Cart Non-Empty?          |
                    |  Validates Name, Delivery Address & Payment Method on /checkout   |
                    +===================================================================+
                                    /                                   \
                                   /                                     \
        [ NO ] Invalid / Empty Field                                      [ YES ] All Fields Valid -> Place Order
        Form.validate() returns false                                     OrderProvider.placeOrder() + clearCart()
                  |                                                                 |
                  v                                                                 v
+---------------------------------------------------+             +---------------------------------------------------+
|          Stay on CheckoutScreen (/checkout)       |             |           Order Confirmation AlertDialog          |
|  Highlights missing Name or Delivery Address      |             |  Creates OrderModel (ORD-1002+) + Pushes Alert    |
|  inline; Order is NOT created until valid         |             |  Clears CartProvider & displays Order ID          |
+---------------------------------------------------+             +---------------------------------------------------+
                  |                                                                 |
                  ^                                                                 v
          Fix Form & Retry                                               Continue to Post-Order Screens
                                                                                    |
   LEFT (UI): Open Orders (/orders) or                |         RIGHT (Backend/State): Post-Order State Read
   Alerts (/notifications)                            |         OrderProvider lists OrderModel history;
   Inspects 'Confirmed' order & taps 'Mark All Read'  |         NotificationProvider resets unread badge to 0
                                                      v
                    +-------------------------------------------------------------------+
                    |         END OF PRIMARY JOURNEY: Order Tracked & Ready             |
                    |  User can continue browsing, managing favorites,                  |
                    |  editing profile, or logging out                                  |
                    +-------------------------------------------------------------------+
```

---

## 3. All Secondary & Feature-Specific Workflows

### Workflow 3.1 — Favorites Bookmarking & Persistence Flow

```text
                    +-------------------------------------------------------------------+
                    |        RestaurantCard / MenuItemCard / Detail Screen              |
                    |  User taps Heart (Favorite) Icon Button                           |
                    +-------------------------------------------------------------------+
                                                      |
   LEFT (UI): Heart Icon Toggles Filled / Outline     |         RIGHT (Backend/Storage): Set<String> + Disk Sync
   context.read<FavoriteProvider>()                   |         Updates ID Set in RAM -> Async
   .toggleRestaurant / toggleMenuItem                 |         SharedPreferences.setStringList('flavorista_fav_*')
                                                      v
                    +===================================================================+
                    |           DECISION: Are Saved Favorite IDs > 0?                   |
                    |           Checked in FavoritesScreen (MainShell Tab 2)            |
                    +===================================================================+
                                    /                                   \
                                   /                                     \
        [ NO ] No Saved Favorites                                         [ YES ] Saved Favorites Exist
        favoriteRestaurantIds.isEmpty &&                                  Cross-references IDs with
        favoriteMenuIds.isEmpty                                           RestaurantProvider
                  |                                                                 |
                  v                                                                 v
+---------------------------------------------------+             +---------------------------------------------------+
|            Renders EmptyStateWidget               |             |   Renders Saved RestaurantCard & MenuItemCard     |
|  Shows prompt to bookmark favorite restaurants    |             |   Persists across Chrome reload / app restart     |
|  or dishes                                        |             |                                                   |
+---------------------------------------------------+             +---------------------------------------------------+
                  |                                                                 |
                  v                                                                 v
           Tap Heart to Add                                              Tap Item to View or Order
```

### Workflow 3.2 — Star Rating & User Review Submission Flow

```text
                    +-------------------------------------------------------------------+
                    |        RestaurantDetailScreen / MenuItemDetailScreen              |
                    |  User selects Star Rating (1-5), enters comment, and taps Submit  |
                    +-------------------------------------------------------------------+
                                                      |
   LEFT (UI): Validates non-empty review text         |         RIGHT (Backend/State): In-Memory Review Insert
   Reads reviewerName from AuthProvider.user          |         RestaurantProvider.addReview() creates ReviewModel
                                                      |         -> prepends list -> notifyListeners()
                                                      v
                    +-------------------------------------------------------------------+
                    |        Live Review Feed Updated on Detail Screen                  |
                    |  New ReviewModel renders immediately with reviewer name,          |
                    |  star rating, and timestamp                                       |
                    +-------------------------------------------------------------------+
```

### Workflow 3.3 — Profile Edit, Material 3 Theme Switch & Logout Flow

```text
                    +-------------------------------------------------------------------+
                    |             ProfileScreen (MainShell Tab 3)                       |
                    |  3 Actions Available:                                             |
                    |  [A] Toggle Dark/Light Theme | [B] Save Profile | [C] Logout      |
                    +-------------------------------------------------------------------+
                                                      |
   LEFT (UI): SwitchListTile / Save Button / Logout   |         RIGHT (Backend/Storage): SharedPreferences Sync
   Theme toggle, Profile Form submit, or Logout tap   |         [A] setBool('flavorista_dark_mode')
                                                      |         [B] updateProfile() strings
                                                      |         [C] setBool('flavorista_logged_in', false)
                                                      v
                    +===================================================================+
                    |               DECISION: Did User Tap Logout?                      |
                    |        Session Termination vs. In-Session Profile/Theme Update    |
                    +===================================================================+
                                    /                                   \
                                   /                                     \
        [ NO ] Theme Toggle or Profile Save                               [ YES ] User Confirmed Logout
        notifyListeners() updates UI in-place                             AuthProvider.logout() clears session flag
                  |                                                                 |
                  v                                                                 v
+---------------------------------------------------+             +---------------------------------------------------+
|           Remains on ProfileScreen                |             |         Routes to LoginScreen (/login)            |
|  Switches AppTheme.lightTheme / darkTheme OR      |             |  Via Navigator.pushReplacementNamed('/login')     |
|  shows saved SnackBar                             |             |                                                   |
+---------------------------------------------------+             +---------------------------------------------------+
                  |                                                                 |
                  v                                                                 v
            Session Active                                                   Session Ended
```
