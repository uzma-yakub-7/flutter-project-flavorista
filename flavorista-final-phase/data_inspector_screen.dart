import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../providers/auth_provider.dart';
import '../providers/cart_provider.dart';
import '../providers/favorite_provider.dart';
import '../providers/notification_provider.dart';
import '../providers/order_provider.dart';
import '../providers/restaurant_provider.dart';
import '../providers/theme_provider.dart';

class DataInspectorScreen extends StatefulWidget {
  const DataInspectorScreen({super.key});

  @override
  State<DataInspectorScreen> createState() => _DataInspectorScreenState();
}

class _DataInspectorScreenState extends State<DataInspectorScreen> {
  Map<String, Object> _prefsData = {};
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadPrefs();
  }

  Future<void> _loadPrefs() async {
    setState(() => _loading = true);
    final prefs = await SharedPreferences.getInstance();
    final keys = prefs.getKeys().toList()..sort();
    final map = <String, Object>{};
    for (final key in keys) {
      final val = prefs.get(key);
      if (val != null) map[key] = val;
    }
    if (!mounted) return;
    setState(() {
      _prefsData = map;
      _loading = false;
    });
  }

  Future<void> _clearAllPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    await _loadPrefs();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('SharedPreferences cleared! Restart app to reset state.')),
    );
  }

  Widget _buildTableCard({
    required String title,
    required String subtitle,
    required List<String> columns,
    required List<List<String>> rows,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 2),
            Text(subtitle, style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
            const SizedBox(height: 10),
            if (rows.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 8),
                child: Text('No records found.', style: TextStyle(fontStyle: FontStyle.italic)),
              )
            else
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  headingRowHeight: 36,
                  dataRowMinHeight: 34,
                  dataRowMaxHeight: 48,
                  columns: columns
                      .map((c) => DataColumn(
                            label: Text(c, style: const TextStyle(fontWeight: FontWeight.bold)),
                          ))
                      .toList(),
                  rows: rows
                      .map((r) => DataRow(
                            cells: r.map((cell) => DataCell(Text(cell))).toList(),
                          ))
                      .toList(),
                ),
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final restaurantProv = context.watch<RestaurantProvider>();
    final cartProv = context.watch<CartProvider>();
    final orderProv = context.watch<OrderProvider>();
    final favProv = context.watch<FavoriteProvider>();
    final notifProv = context.watch<NotificationProvider>();
    final themeProv = context.watch<ThemeProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Flavorista Data & Storage Viewer'),
        actions: [
          IconButton(
            tooltip: 'Refresh SharedPreferences',
            onPressed: _loadPrefs,
            icon: const Icon(Icons.refresh),
          ),
          IconButton(
            tooltip: 'Clear SharedPreferences',
            onPressed: _clearAllPrefs,
            icon: const Icon(Icons.delete_forever),
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _buildTableCard(
                  title: '1. SharedPreferences (Persistent Disk / Chrome localStorage)',
                  subtitle: 'Survives page refresh & app restart (\${_prefsData.length} keys)',
                  columns: const ['Key', 'Dart Type', 'Stored Value'],
                  rows: _prefsData.entries
                      .map((e) => [e.key, e.value.runtimeType.toString(), e.value.toString()])
                      .toList(),
                ),
                _buildTableCard(
                  title: '2. AuthProvider & ThemeProvider (Active Session)',
                  subtitle: 'Current logged-in user & Material 3 theme mode',
                  columns: const ['Field', 'Value'],
                  rows: [
                    ['isLoggedIn', auth.isLoggedIn.toString()],
                    ['User Name', auth.user?.name ?? 'Guest'],
                    ['Email', auth.user?.email ?? '-'],
                    ['Phone', auth.user?.phone ?? '-'],
                    ['Address', auth.user?.address ?? '-'],
                    ['Dark Mode', themeProv.isDarkMode.toString()],
                  ],
                ),
                _buildTableCard(
                  title: '3. Restaurants Table (MockDataService RAM)',
                  subtitle: '\${restaurantProv.restaurants.length} restaurants loaded',
                  columns: const ['ID', 'Name', 'Cuisine', 'Rating', 'Delivery'],
                  rows: restaurantProv.restaurants
                      .map((r) => [
                            r.id,
                            r.name,
                            r.cuisine,
                            r.rating.toStringAsFixed(1),
                            r.deliveryTime,
                          ])
                      .toList(),
                ),
                _buildTableCard(
                  title: '4. Menu Items Table (MockDataService RAM)',
                  subtitle: '\${restaurantProv.allMenuItems.length} dishes loaded',
                  columns: const ['ID', 'Dish Name', 'Category', 'Price', 'Veg'],
                  rows: restaurantProv.allMenuItems
                      .map((m) => [
                            m.id,
                            m.name,
                            m.category,
                            '\$\${m.price.toStringAsFixed(2)}',
                            m.isVeg ? 'Yes' : 'No',
                          ])
                      .toList(),
                ),
                _buildTableCard(
                  title: '5. CartProvider Table (Live RAM)',
                  subtitle:
                      'Items: \${cartProv.totalQuantity} | Subtotal: \$\${cartProv.subtotal.toStringAsFixed(2)} | Discount: -\$\${cartProv.discountAmount.toStringAsFixed(2)} | Total: \$\${cartProv.finalTotal.toStringAsFixed(2)}',
                  columns: const ['Item ID', 'Dish', 'Qty', 'Unit Price', 'Line Total'],
                  rows: cartProv.items
                      .map((c) => [
                            c.menuItem.id,
                            c.menuItem.name,
                            c.quantity.toString(),
                            '\$\${c.menuItem.price.toStringAsFixed(2)}',
                            '\$\${(c.menuItem.price * c.quantity).toStringAsFixed(2)}',
                          ])
                      .toList(),
                ),
                _buildTableCard(
                  title: '6. OrderProvider Table (Live RAM)',
                  subtitle: '\${orderProv.orders.length} total orders',
                  columns: const ['Order ID', 'Items Count', 'Total Paid', 'Status'],
                  rows: orderProv.orders
                      .map((o) => [
                            o.id,
                            o.items.length.toString(),
                            '\$\${o.totalAmount.toStringAsFixed(2)}',
                            o.status,
                          ])
                      .toList(),
                ),
                _buildTableCard(
                  title: '7. Favorites & Notifications State',
                  subtitle: 'Bookmarked IDs & unread alert counter',
                  columns: const ['Store', 'Count / IDs'],
                  rows: [
                    ['Favorite Restaurant IDs', favProv.favoriteRestaurantIds.join(', ')],
                    ['Favorite Menu Item IDs', favProv.favoriteMenuIds.join(', ')],
                    ['Total Notifications', notifProv.notifications.length.toString()],
                    ['Unread Notifications', notifProv.unreadCount.toString()],
                  ],
                ),
              ],
            ),
    );
  }
}
