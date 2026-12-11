import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/restaurant_provider.dart';
import '../providers/cart_provider.dart';
import '../providers/favorite_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/reusable_widgets.dart';
import 'menu_item_detail_screen.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final restProv = context.watch<RestaurantProvider>();
    final cartProv = context.read<CartProvider>();
    final favProv = context.watch<FavoriteProvider>();
    final filtered = restProv.filteredMenuItems;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        TextField(
          onChanged: restProv.updateSearchQuery,
          decoration: const InputDecoration(
            hintText: 'Search menu dishes or categories...',
            prefixIcon: Icon(Icons.search),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 42,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: const Text('All'),
                  selected: restProv.selectedCategory == 'All',
                  selectedColor: AppTheme.primaryCoral.withValues(alpha: 0.2),
                  onSelected: (_) => restProv.selectCategory('All'),
                ),
              ),
              ...restProv.categories.map(
                (cat) => Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text('${cat.emoji} ${cat.name}'),
                    selected: restProv.selectedCategory == cat.name,
                    selectedColor: AppTheme.primaryCoral.withValues(alpha: 0.2),
                    onSelected: (_) => restProv.selectCategory(cat.name),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        if (filtered.isEmpty)
          const EmptyStateWidget(
            icon: Icons.fastfood_outlined,
            title: 'No matching menu items',
            subtitle: 'Try clearing your search filter or picking another category.',
          )
        else
          ...filtered.map(
            (item) {
              final restName = restProv.restaurantNameById(item.restaurantId);
              return MenuItemCard(
                item: item,
                restaurantName: restName,
                isFavorite: favProv.isMenuFavorite(item.id),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MenuItemDetailScreen(
                        item: item,
                        restaurantName: restName,
                      ),
                    ),
                  );
                },
                onAddToCart: () {
                  cartProv.addToCart(item, restName);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Added ${item.name} to cart.')),
                  );
                },
                onToggleFavorite: () => favProv.toggleMenuFavorite(item.id),
              );
            },
          ),
      ],
    );
  }
}
