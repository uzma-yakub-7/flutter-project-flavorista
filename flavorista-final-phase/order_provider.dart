import 'package:flutter/material.dart';
import '../models/models.dart';

class OrderProvider extends ChangeNotifier {
  final List<OrderModel> _orders = [];

  List<OrderModel> get orders => List.unmodifiable(_orders);

  void loadOrders() {
    if (_orders.isEmpty) {
      _orders.add(
        const OrderModel(
          id: 'ORD-1001',
          customerName: 'Arafat Hossain',
          deliveryAddress: 'University Road, Sylhet',
          paymentMethod: 'Cash on Delivery',
          subtotal: 17.50,
          discountAmount: 3.50,
          finalTotal: 14.00,
          status: 'Delivered',
          createdAt: 'Yesterday',
          itemCount: 2,
        ),
      );
      notifyListeners();
    }
  }

  OrderModel placeOrder({
    required String customerName,
    required String deliveryAddress,
    required String paymentMethod,
    required double subtotal,
    required double discountAmount,
    required double finalTotal,
    required int itemCount,
  }) {
    final order = OrderModel(
      id: 'ORD-${1002 + _orders.length}',
      customerName: customerName.trim(),
      deliveryAddress: deliveryAddress.trim(),
      paymentMethod: paymentMethod,
      subtotal: subtotal,
      discountAmount: discountAmount,
      finalTotal: finalTotal,
      status: 'Confirmed',
      createdAt: 'Just now',
      itemCount: itemCount,
    );
    _orders.insert(0, order);
    notifyListeners();
    return order;
  }
}
