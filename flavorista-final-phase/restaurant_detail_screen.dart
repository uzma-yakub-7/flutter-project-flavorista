import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/models.dart';
import '../providers/restaurant_provider.dart';
import '../providers/cart_provider.dart';
import '../providers/favorite_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/reusable_widgets.dart';
import 'menu_item_detail_screen.dart';

class RestaurantDetailScreen extends StatelessWidget {
  final Restaurant restaurant;

  const RestaurantDetailScreen({super.key, required this.restaurant});

  @override
  Widget build(BuildContext context) {
    final items = context.watch<RestaurantProvider>().itemsForRestaurant(restaurant.id);
    final cartProv = context.read<CartProvider>();
    final favProv = context.watch<FavoriteProvider>();
    final isFav = favProv.isRestaurantFavorite(restaurant.id);

    return Scaffold(
      appBar: AppBar(
        title: Text(restaurant.name),
        actions: [
          IconButton(
            onPressed: () => favProv.toggleRestaurantFavorite(restaurant.id),
            icon: Icon(
              isFav ? Icons.favorite : Icons.favorite_border,
              color: isFav ? Colors.redAccent : null,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    restaurant.cuisine,
                    style: const TextStyle(
                      color: AppTheme.primaryCoral,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    restaurant.description,
                    style: const TextStyle(fontSize: 14),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Location: ${restaurant.location}'),
                      StatusChip(
                        label: restaurant.deliveryTime,
                        color: AppTheme.accentMint,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          const SectionHeader(title: 'Menu Dishes'),
          const SizedBox(height: 10),
          ...items.map(
            (item) => MenuItemCard(
              item: item,
              restaurantName: restaurant.name,
              isFavorite: favProv.isMenuFavorite(item.id),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => MenuItemDetailScreen(
                      item: item,
                      restaurantName: restaurant.name,
                    ),
                  ),
                );
              },
              onAddToCart: () {
                cartProv.addToCart(item, restaurant.name);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Added ${item.name} to cart.')),
                );
              },
              onToggleFavorite: () => favProv.toggleMenuFavorite(item.id),
            ),
          ),
        ],
      ),
    );
  }
}
