import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/restaurant_provider.dart';
import '../providers/favorite_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/reusable_widgets.dart';
import 'restaurant_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().currentUser;
    final restaurantProv = context.watch<RestaurantProvider>();
    final favProv = context.watch<FavoriteProvider>();

    return RefreshIndicator(
      onRefresh: () async {
        restaurantProv.loadInitialData();
      },
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppTheme.primaryCoral, AppTheme.secondaryAmber],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome back, ${user.name}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Use code STUDENT20 for 20% off or FLAVOR10 for 10% off at checkout.',
                  style: TextStyle(color: Colors.white, fontSize: 13),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: AppTheme.primaryCoral,
                      ),
                      onPressed: () => Navigator.pushNamed(context, '/cart'),
                      icon: const Icon(Icons.shopping_bag_outlined, size: 18),
                      label: const Text('Open Cart'),
                    ),
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: const BorderSide(color: Colors.white),
                      ),
                      onPressed: () => Navigator.pushNamed(context, '/orders'),
                      icon: const Icon(Icons.receipt_long_outlined, size: 18),
                      label: const Text('Order History'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const SectionHeader(title: 'Featured Restaurants'),
          const SizedBox(height: 10),
          ...restaurantProv.restaurants.map(
            (restaurant) => RestaurantCard(
              restaurant: restaurant,
              isFavorite: favProv.isRestaurantFavorite(restaurant.id),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => RestaurantDetailScreen(restaurant: restaurant),
                  ),
                );
              },
              onToggleFavorite: () => favProv.toggleRestaurantFavorite(restaurant.id),
            ),
          ),
        ],
      ),
    );
  }
}
