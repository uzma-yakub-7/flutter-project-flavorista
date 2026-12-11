import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/models.dart';
import '../providers/cart_provider.dart';
import '../providers/favorite_provider.dart';
import '../providers/restaurant_provider.dart';
import '../providers/auth_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/reusable_widgets.dart';

class MenuItemDetailScreen extends StatefulWidget {
  final MenuItem item;
  final String restaurantName;

  const MenuItemDetailScreen({
    super.key,
    required this.item,
    required this.restaurantName,
  });

  @override
  State<MenuItemDetailScreen> createState() => _MenuItemDetailScreenState();
}

class _MenuItemDetailScreenState extends State<MenuItemDetailScreen> {
  final _reviewKey = GlobalKey<FormState>();
  final _commentController = TextEditingController();
  double _rating = 5.0;

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  void _submitReview() {
    if (!_reviewKey.currentState!.validate()) return;
    final reviewer = context.read<AuthProvider>().currentUser.name;
    context.read<RestaurantProvider>().addReview(
          targetName: widget.item.name,
          reviewerName: reviewer,
          rating: _rating,
          comment: _commentController.text,
        );
    _commentController.clear();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Review submitted successfully.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final favProv = context.watch<FavoriteProvider>();
    final isFav = favProv.isMenuFavorite(widget.item.id);
    final reviews = context.watch<RestaurantProvider>().reviews;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.item.name),
        actions: [
          IconButton(
            onPressed: () => favProv.toggleMenuFavorite(widget.item.id),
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
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  StatusChip(
                    label: widget.item.categoryName,
                    color: AppTheme.primaryCoral,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    widget.item.name,
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    widget.restaurantName,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 12),
                  Text(widget.item.description),
                  const SizedBox(height: 14),
                  Text(
                    '\$${widget.item.price.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                      color: AppTheme.accentMint,
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        context.read<CartProvider>().addToCart(
                              widget.item,
                              widget.restaurantName,
                            );
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Added ${widget.item.name} to cart.')),
                        );
                      },
                      icon: const Icon(Icons.add_shopping_cart),
                      label: const Text('Add to Cart'),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          const SectionHeader(title: 'Leave a Review'),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _reviewKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Rating:', style: TextStyle(fontWeight: FontWeight.w700)),
                        DropdownButton<double>(
                          value: _rating,
                          items: [5.0, 4.5, 4.0, 3.5, 3.0]
                              .map((r) => DropdownMenuItem(value: r, child: Text('$r ★')))
                              .toList(),
                          onChanged: (v) {
                            if (v != null) setState(() => _rating = v);
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: _commentController,
                      decoration: const InputDecoration(
                        labelText: 'Write your review',
                      ),
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? 'Please enter review text before submitting.'
                          : null,
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: _submitReview,
                        child: const Text('Submit Review'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          const SectionHeader(title: 'Recent Reviews'),
          const SizedBox(height: 8),
          ...reviews.map(
            (rev) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                title: Text('${rev.reviewerName} • ${rev.rating.toStringAsFixed(1)} ★'),
                subtitle: Text('${rev.targetName}\n${rev.comment}'),
                trailing: Text(rev.createdAt),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
