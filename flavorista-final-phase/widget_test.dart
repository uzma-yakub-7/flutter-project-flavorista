import 'package:flutter_test/flutter_test.dart';
import 'package:flavorista/models/models.dart';
import 'package:flavorista/providers/cart_provider.dart';

void main() {
  test('CartProvider calculates subtotal and STUDENT20 discount accurately', () {
    final cart = CartProvider();
    const dish = MenuItem(
      id: 'test-1',
      restaurantId: 'r-1',
      name: 'Test Burger',
      categoryName: 'Burgers',
      price: 20.0,
      description: 'Tasty burger',
      isVegetarian: false,
    );

    cart.addToCart(dish, 'Test Grill');
    expect(cart.subtotal, 20.0);

    cart.applyCoupon('STUDENT20');
    expect(cart.discountAmount, 4.0);
    expect(cart.finalTotal, 16.0);
  });
}
