class UserModel {
  final String name;
  final String email;
  final String phone;
  final String address;

  const UserModel({
    required this.name,
    required this.email,
    required this.phone,
    required this.address,
  });

  UserModel copyWith({
    String? name,
    String? email,
    String? phone,
    String? address,
  }) {
    return UserModel(
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      address: address ?? this.address,
    );
  }
}

class CategoryModel {
  final String id;
  final String name;
  final String emoji;

  const CategoryModel({
    required this.id,
    required this.name,
    required this.emoji,
  });
}

class Restaurant {
  final String id;
  final String name;
  final String cuisine;
  final double rating;
  final String deliveryTime;
  final String location;
  final String description;
  final String badgeText;

  const Restaurant({
    required this.id,
    required this.name,
    required this.cuisine,
    required this.rating,
    required this.deliveryTime,
    required this.location,
    required this.description,
    required this.badgeText,
  });
}

class MenuItem {
  final String id;
  final String restaurantId;
  final String name;
  final String categoryName;
  final double price;
  final String description;
  final bool isVegetarian;

  const MenuItem({
    required this.id,
    required this.restaurantId,
    required this.name,
    required this.categoryName,
    required this.price,
    required this.description,
    required this.isVegetarian,
  });
}

class CartItem {
  final MenuItem menuItem;
  final String restaurantName;
  int quantity;

  CartItem({
    required this.menuItem,
    required this.restaurantName,
    this.quantity = 1,
  });

  double get total => menuItem.price * quantity;
}

class Coupon {
  final String code;
  final String title;
  final double discountPercent;
  final double minOrderAmount;

  const Coupon({
    required this.code,
    required this.title,
    required this.discountPercent,
    required this.minOrderAmount,
  });
}

class OrderModel {
  final String id;
  final String customerName;
  final String deliveryAddress;
  final String paymentMethod;
  final double subtotal;
  final double discountAmount;
  final double finalTotal;
  final String status;
  final String createdAt;
  final int itemCount;

  const OrderModel({
    required this.id,
    required this.customerName,
    required this.deliveryAddress,
    required this.paymentMethod,
    required this.subtotal,
    required this.discountAmount,
    required this.finalTotal,
    required this.status,
    required this.createdAt,
    required this.itemCount,
  });
}

class ReviewModel {
  final String id;
  final String targetName;
  final String reviewerName;
  final double rating;
  final String comment;
  final String createdAt;

  const ReviewModel({
    required this.id,
    required this.targetName,
    required this.reviewerName,
    required this.rating,
    required this.comment,
    required this.createdAt,
  });
}

class AppNotification {
  final String id;
  final String title;
  final String message;
  final String timeLabel;
  bool isRead;

  AppNotification({
    required this.id,
    required this.title,
    required this.message,
    required this.timeLabel,
    this.isRead = false,
  });
}
