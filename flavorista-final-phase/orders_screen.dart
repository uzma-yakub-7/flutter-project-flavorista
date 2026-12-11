import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/order_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/reusable_widgets.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orders = context.watch<OrderProvider>().orders;

    return Scaffold(
      appBar: AppBar(title: const Text('Order History')),
      body: orders.isEmpty
          ? const EmptyStateWidget(
              icon: Icons.receipt_long_outlined,
              title: 'No orders yet',
              subtitle: 'Complete a checkout to see your Flavorista order history here.',
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final order = orders[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '${order.id} • ${order.createdAt}',
                              style: const TextStyle(fontWeight: FontWeight.w800),
                            ),
                            StatusChip(
                              label: order.status,
                              color: AppTheme.accentMint,
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text('Customer: ${order.customerName}'),
                        Text('Address: ${order.deliveryAddress}'),
                        Text('Payment: ${order.paymentMethod} (${order.itemCount} items)'),
                        const SizedBox(height: 8),
                        Text(
                          'Paid: \$${order.finalTotal.toStringAsFixed(2)} (Saved \$${order.discountAmount.toStringAsFixed(2)})',
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            color: AppTheme.primaryCoral,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
