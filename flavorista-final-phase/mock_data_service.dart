import '../models/models.dart';

class MockDataService {
  static List<CategoryModel> getCategories() {
    return const [
      CategoryModel(id: 'c1', name: 'Burgers', emoji: '🍔'),
      CategoryModel(id: 'c2', name: 'Pizza', emoji: '🍕'),
      CategoryModel(id: 'c3', name: 'Bowls', emoji: '🥗'),
      CategoryModel(id: 'c4', name: 'Desserts', emoji: '🍰'),
      CategoryModel(id: 'c5', name: 'Beverages', emoji: '🥤'),
    ];
  }

  static List<Restaurant> getRestaurants() {
    return const [
      Restaurant(
        id: 'r1',
        name: 'Saffron Grill House',
        cuisine: 'Artisan Burgers & Grills',
        rating: 4.8,
        deliveryTime: '20-30 min',
        location: 'Downtown Food District',
        description: 'Flame-seared burgers, herb-roasted sides, and house sauces crafted fresh every hour.',
        badgeText: 'Popular',
      ),
      Restaurant(
        id: 'r2',
        name: 'Amber Oven Pizzeria',
        cuisine: 'Wood-Fired Pizza & Pasta',
        rating: 4.7,
        deliveryTime: '25-35 min',
        location: 'Central Market Plaza',
        description: 'Crisp sourdough crusts baked over warm embers with fresh basil, mozzarella, and rich marinara.',
        badgeText: 'Top Rated',
      ),
      Restaurant(
        id: 'r3',
        name: 'Mint Leaf Kitchen',
        cuisine: 'Fresh Bowls & Healthy Eats',
        rating: 4.9,
        deliveryTime: '15-25 min',
        location: 'Green Avenue',
        description: 'Vibrant grain bowls, crisp garden greens, citrus dressings, and wholesome desserts.',
        badgeText: 'Fresh Pick',
      ),
    ];
  }

  static List<MenuItem> getMenuItems() {
    return const [
      MenuItem(
        id: 'm1',
        restaurantId: 'r1',
        name: 'Smoky Coral Double Burger',
        categoryName: 'Burgers',
        price: 12.50,
        description: 'Double beef patty, cheddar melt, caramelized onions, and tangy coral glaze on brioche.',
        isVegetarian: false,
      ),
      MenuItem(
        id: 'm2',
        restaurantId: 'r1',
        name: 'Crispy Herb Fries',
        categoryName: 'Burgers',
        price: 5.00,
        description: 'Golden potato fries tossed with fresh mint, rosemary, and sea salt.',
        isVegetarian: true,
      ),
      MenuItem(
        id: 'm3',
        restaurantId: 'r2',
        name: 'Golden Amber Margherita',
        categoryName: 'Pizza',
        price: 14.00,
        description: 'San Marzano tomato sauce, fresh mozzarella pearls, olive oil, and sweet basil leaves.',
        isVegetarian: true,
      ),
      MenuItem(
        id: 'm4',
        restaurantId: 'r2',
        name: 'Pepperoni Feast Slice Box',
        categoryName: 'Pizza',
        price: 16.50,
        description: 'Generous spicy pepperoni rounds over bubbly cheese and stone-baked crust.',
        isVegetarian: false,
      ),
      MenuItem(
        id: 'm5',
        restaurantId: 'r3',
        name: 'Garden Mint Harvest Bowl',
        categoryName: 'Bowls',
        price: 11.00,
        description: 'Quinoa, avocado slices, roasted chickpeas, cucumber, and zesty mint-lime dressing.',
        isVegetarian: true,
      ),
      MenuItem(
        id: 'm6',
        restaurantId: 'r3',
        name: 'Honey Citrus Cheesecake',
        categoryName: 'Desserts',
        price: 6.50,
        description: 'Creamy baked cheesecake finished with golden amber honey and citrus zest.',
        isVegetarian: true,
      ),
      MenuItem(
        id: 'm7',
        restaurantId: 'r1',
        name: 'Sparkling Lime Cooler',
        categoryName: 'Beverages',
        price: 4.00,
        description: 'Chilled sparkling water infused with fresh lime, mint leaf, and a touch of cane syrup.',
        isVegetarian: true,
      ),
    ];
  }

  static List<Coupon> getCoupons() {
    return const [
      Coupon(
        code: 'FLAVOR10',
        title: 'Regular 10% Off',
        discountPercent: 10,
        minOrderAmount: 10.0,
      ),
      Coupon(
        code: 'STUDENT20',
        title: 'Student 20% Special',
        discountPercent: 20,
        minOrderAmount: 12.0,
      ),
      Coupon(
        code: 'SEASON15',
        title: 'Seasonal 15% Feast',
        discountPercent: 15,
        minOrderAmount: 15.0,
      ),
    ];
  }

  static List<ReviewModel> getInitialReviews() {
    return const [
      ReviewModel(
        id: 'rev1',
        targetName: 'Saffron Grill House',
        reviewerName: 'Nadia Rahman',
        rating: 4.9,
        comment: 'The Smoky Coral Double Burger arrived warm and the herb fries were super crisp.',
        createdAt: 'Today',
      ),
      ReviewModel(
        id: 'rev2',
        targetName: 'Amber Oven Pizzeria',
        reviewerName: 'Tariq Hasan',
        rating: 4.7,
        comment: 'Authentic crust texture and quick order confirmation inside Flavorista.',
        createdAt: 'Yesterday',
      ),
    ];
  }

  static List<AppNotification> getInitialNotifications() {
    return [
      AppNotification(
        id: 'n1',
        title: 'Welcome to Flavorista',
        message: 'Explore restaurants, apply coupons like STUDENT20, and track your orders easily.',
        timeLabel: 'Just now',
        isRead: false,
      ),
      AppNotification(
        id: 'n2',
        title: 'Seasonal Discount Active',
        message: 'Use code SEASON15 on orders above \$15.00 to save 15% at checkout.',
        timeLabel: '1 hour ago',
        isRead: false,
      ),
    ];
  }
}
