import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/favorite_provider.dart';
import '../providers/restaurant_provider.dart';
import '../providers/cart_provider.dart';
import '../widgets/reusable_widgets.dart';
import 'restaurant_detail_screen.dart';
import 'menu_item_detail_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favProv = context.watch<FavoriteProvider>();
    final restProv = context.watch<RestaurantProvider>();
    final cartProv = context.read<CartProvider>();

    final favRestaurants = restProv.restaurants
        .where((r) => favProv.isRestaurantFavorite(r.id))
        .toList();
    final favMenuItems = restProv.menuItems
        .where((m) => favProv.isMenuFavorite(m.id))
        .toList();

    if (favRestaurants.isEmpty && favMenuItems.isEmpty) {
      return const EmptyStateWidget(
        icon: Icons.favorite_border,
        title: 'No favorites saved yet',
        subtitle: 'Tap the heart icon on any restaurant or dish to keep it handy.',
      );
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (favRestaurants.isNotEmpty) ...[
          const SectionHeader(title: 'Favorite Restaurants'),
          const SizedBox(height: 8),
          ...favRestaurants.map(
            (r) => RestaurantCard(
              restaurant: r,
              isFavorite: true,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => RestaurantDetailScreen(restaurant: r),
                  ),
                );
              },
              onToggleFavorite: () => favProv.toggleRestaurantFavorite(r.id),
            ),
          ),
          const SizedBox(height: 12),
        ],
        if (favMenuItems.isNotEmpty) ...[
          const SectionHeader(title: 'Favorite Menu Dishes'),
          const SizedBox(height: 8),
          ...favMenuItems.map(
            (m) {
              final rName = restProv.restaurantNameById(m.restaurantId);
              return MenuItemCard(
                item: m,
                restaurantName: rName,
                isFavorite: true,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MenuItemDetailScreen(item: m, restaurantName: rName),
                    ),
                  );
                },
                onAddToCart: () {
                  cartProv.addToCart(m, rName);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Added ${m.name} to cart.')),
                  );
                },
                onToggleFavorite: () => favProv.toggleMenuFavorite(m.id),
              );
            },
          ),
        ],
      ],
    );
  }
}
