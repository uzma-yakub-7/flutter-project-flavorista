import 'package:flutter/material.dart';
import '../models/models.dart';
import '../services/mock_data_service.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];
  Coupon? _appliedCoupon;
  String? _couponMessage;
  bool _couponIsError = false;

  List<CartItem> get items => List.unmodifiable(_items);
  Coupon? get appliedCoupon => _appliedCoupon;
  String? get couponMessage => _couponMessage;
  bool get couponIsError => _couponIsError;

  int get totalItemCount {
    int count = 0;
    for (final item in _items) {
      count += item.quantity;
    }
    return count;
  }

  double get subtotal {
    double sum = 0;
    for (final item in _items) {
      sum += item.total;
    }
    return sum;
  }

  double get discountAmount {
    if (_appliedCoupon == null) return 0;
    if (subtotal < _appliedCoupon!.minOrderAmount) return 0;
    return subtotal * (_appliedCoupon!.discountPercent / 100.0);
  }

  double get finalTotal {
    final total = subtotal - discountAmount;
    return total < 0 ? 0 : total;
  }

  void addToCart(MenuItem menuItem, String restaurantName) {
    final index = _items.indexWhere((c) => c.menuItem.id == menuItem.id);
    if (index >= 0) {
      _items[index].quantity += 1;
    } else {
      _items.add(CartItem(menuItem: menuItem, restaurantName: restaurantName));
    }
    _revalidateCoupon();
    notifyListeners();
  }

  void incrementQuantity(String menuItemId) {
    final index = _items.indexWhere((c) => c.menuItem.id == menuItemId);
    if (index >= 0) {
      _items[index].quantity += 1;
      _revalidateCoupon();
      notifyListeners();
    }
  }

  void decrementQuantity(String menuItemId) {
    final index = _items.indexWhere((c) => c.menuItem.id == menuItemId);
    if (index >= 0) {
      if (_items[index].quantity > 1) {
        _items[index].quantity -= 1;
      } else {
        _items.removeAt(index);
      }
      _revalidateCoupon();
      notifyListeners();
    }
  }

  void removeItem(String menuItemId) {
    _items.removeWhere((c) => c.menuItem.id == menuItemId);
    _revalidateCoupon();
    notifyListeners();
  }

  void applyCoupon(String rawCode) {
    final normalized = rawCode.trim().toUpperCase();
    if (normalized.isEmpty) {
      _couponMessage = 'Please enter a coupon code.';
      _couponIsError = true;
      notifyListeners();
      return;
    }

    final available = MockDataService.getCoupons();
    Coupon? found;
    for (final c in available) {
      if (c.code == normalized) {
        found = c;
        break;
      }
    }

    if (found == null) {
      _appliedCoupon = null;
      _couponMessage = 'Invalid coupon code. Try FLAVOR10, STUDENT20, or SEASON15.';
      _couponIsError = true;
      notifyListeners();
      return;
    }

    if (subtotal < found.minOrderAmount) {
      _appliedCoupon = null;
      _couponMessage =
          '${found.code} requires a minimum order of \$${found.minOrderAmount.toStringAsFixed(2)}.';
      _couponIsError = true;
      notifyListeners();
      return;
    }

    _appliedCoupon = found;
    _couponMessage =
        'Applied ${found.code} (${found.discountPercent.toStringAsFixed(0)}% off).';
    _couponIsError = false;
    notifyListeners();
  }

  void clearCoupon() {
    _appliedCoupon = null;
    _couponMessage = null;
    _couponIsError = false;
    notifyListeners();
  }

  void _revalidateCoupon() {
    if (_appliedCoupon != null && subtotal < _appliedCoupon!.minOrderAmount) {
      _couponMessage =
          'Coupon ${_appliedCoupon!.code} paused: order subtotal is below \$${_appliedCoupon!.minOrderAmount.toStringAsFixed(2)}.';
      _couponIsError = true;
    }
  }

  void clearCart() {
    _items.clear();
    _appliedCoupon = null;
    _couponMessage = null;
    _couponIsError = false;
    notifyListeners();
  }
}
