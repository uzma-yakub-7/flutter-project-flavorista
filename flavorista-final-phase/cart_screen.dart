import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../services/mock_data_service.dart';
import '../theme/app_theme.dart';
import '../widgets/reusable_widgets.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final _couponController = TextEditingController();

  @override
  void dispose() {
    _couponController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final coupons = MockDataService.getCoupons();

    return Scaffold(
      appBar: AppBar(title: const Text('Your Cart')),
      body: cart.items.isEmpty
          ? const EmptyStateWidget(
              icon: Icons.shopping_bag_outlined,
              title: 'Your cart is empty',
              subtitle: 'Add dishes from restaurants or the Menu tab to get started.',
            )
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                ...cart.items.map(
                  (cartItem) => Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: ListTile(
                      title: Text(
                        cartItem.menuItem.name,
                        style: const TextStyle(fontWeight: FontWeight.w800),
                      ),
                      subtitle: Text(
                        '${cartItem.restaurantName} • \$${cartItem.menuItem.price.toStringAsFixed(2)} each',
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            onPressed: () => cart.decrementQuantity(cartItem.menuItem.id),
                            icon: const Icon(Icons.remove_circle_outline),
                          ),
                          Text(
                            '${cartItem.quantity}',
                            style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
                          ),
                          IconButton(
                            onPressed: () => cart.incrementQuantity(cartItem.menuItem.id),
                            icon: const Icon(Icons.add_circle_outline),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                const SectionHeader(title: 'Apply Coupon Code'),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: coupons
                      .map(
                        (c) => ActionChip(
                          label: Text('${c.code} (${c.discountPercent.toStringAsFixed(0)}%)'),
                          onPressed: () {
                            _couponController.text = c.code;
                            cart.applyCoupon(c.code);
                          },
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _couponController,
                        decoration: const InputDecoration(
                          hintText: 'Enter code (e.g., STUDENT20)',
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: () => cart.applyCoupon(_couponController.text),
                      child: const Text('Apply'),
                    ),
                  ],
                ),
                if (cart.couponMessage != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    cart.couponMessage!,
                    style: TextStyle(
                      color: cart.couponIsError ? Colors.redAccent : AppTheme.accentMint,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
                const SizedBox(height: 18),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Subtotal'),
                            Text('\$${cart.subtotal.toStringAsFixed(2)}'),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Discount'),
                            Text(
                              '-\$${cart.discountAmount.toStringAsFixed(2)}',
                              style: const TextStyle(
                                color: AppTheme.accentMint,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        const Divider(height: 18),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Total Payable',
                              style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
                            ),
                            Text(
                              '\$${cart.finalTotal.toStringAsFixed(2)}',
                              style: const TextStyle(
                                fontWeight: FontWeight.w900,
                                fontSize: 18,
                                color: AppTheme.primaryCoral,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => Navigator.pushNamed(context, '/checkout'),
                  child: const Text('Proceed to Checkout'),
                ),
              ],
            ),
    );
  }
}
