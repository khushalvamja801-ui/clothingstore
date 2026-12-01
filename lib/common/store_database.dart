import 'package:flutter/material.dart';
import 'app_images.dart';

class Product {
  final String id;
  String title;
  String category;
  double price;
  int stockQty;
  String imageUrl;
  String description;
  List<String> sizes;
  List<Color> colors;
  bool isFavorite;

  Product({
    required this.id,
    required this.title,
    required this.category,
    required this.price,
    required this.stockQty,
    required this.imageUrl,
    required this.description,
    this.sizes = const ['S', 'M', 'L', 'XL', 'XXL'],
    this.colors = const [Colors.blue, Colors.black, Colors.white],
    this.isFavorite = false,
  });
}

class CartItem {
  final Product product;
  String selectedSize;
  Color selectedColor;
  int quantity;

  CartItem({
    required this.product,
    this.selectedSize = 'L',
    required this.selectedColor,
    this.quantity = 1,
  });

  double get totalPrice => product.price * quantity;
}

class OrderItem {
  final String id;
  final String customerName;
  final String customerPhone;
  final String deliveryAddress;
  final List<CartItem> items;
  final double totalAmount;
  String status; // 'New', 'Packed', 'Shipped', 'Delivered'
  final DateTime orderDate;
  final String paymentMethod;

  OrderItem({
    required this.id,
    required this.customerName,
    required this.customerPhone,
    required this.deliveryAddress,
    required this.items,
    required this.totalAmount,
    required this.status,
    required this.orderDate,
    required this.paymentMethod,
  });
}

class CategoryItem {
  final String title;
  int itemCount;
  final String imageUrl;
  bool isActive;

  CategoryItem({
    required this.title,
    required this.itemCount,
    required this.imageUrl,
    this.isActive = true,
  });
}

class StoreDatabase extends ChangeNotifier {
  static final StoreDatabase _instance = StoreDatabase._internal();
  factory StoreDatabase() => _instance;

  StoreDatabase._internal() {
    _initData();
  }

  final List<Product> _products = [];
  final List<CartItem> _cart = [];
  final List<OrderItem> _orders = [];
  final List<CategoryItem> _categories = [];

  List<Product> get products => List.unmodifiable(_products);
  List<CartItem> get cart => List.unmodifiable(_cart);
  List<Product> get wishlist => _products.where((p) => p.isFavorite).toList();
  List<OrderItem> get orders => List.unmodifiable(_orders);
  List<CategoryItem> get categories => List.unmodifiable(_categories);

  double get cartTotal {
    double total = 0;
    for (var item in _cart) {
      total += item.totalPrice;
    }
    return total;
  }

  void _initData() {
    _products.addAll([
      Product(
        id: 'p1',
        title: 'Cotton T-shirt',
        category: 'Men',
        price: 499,
        stockQty: 42,
        imageUrl: AppImages.tShirt,
        description: 'Men | Casual wear | 100% premium cotton',
        isFavorite: false,
      ),
      Product(
        id: 'p2',
        title: 'Floral Dress',
        category: 'Women',
        price: 1299,
        stockQty: 8,
        imageUrl: AppImages.dress,
        description: 'Women | Party wear | Elegant floral print',
        isFavorite: true,
      ),
      Product(
        id: 'p3',
        title: 'Slim Fit Jeans',
        category: 'Men',
        price: 999,
        stockQty: 27,
        imageUrl: AppImages.jeans,
        description: 'Men | Denim | Comfort stretch fit',
        isFavorite: false,
      ),
      Product(
        id: 'p4',
        title: 'Running Shoes',
        category: 'Footwear',
        price: 1899,
        stockQty: 3,
        imageUrl: AppImages.shoes,
        description: 'Unisex | Sport | Breathable mesh',
        isFavorite: false,
      ),
      Product(
        id: 'p5',
        title: 'Formal Shirt',
        category: 'Men',
        price: 899,
        stockQty: 15,
        imageUrl: AppImages.formalShirt,
        description: 'Men | Office wear | Wrinkle-free cotton',
        isFavorite: true,
      ),
      Product(
        id: 'p6',
        title: 'Fleece Hoodie',
        category: 'Men',
        price: 1499,
        stockQty: 18,
        imageUrl: AppImages.hoodie,
        description: 'Unisex | Winterwear | Soft warm fleece',
        isFavorite: true,
      ),
      Product(
        id: 'p7',
        title: 'Leather Jacket',
        category: 'Men',
        price: 2999,
        stockQty: 5,
        imageUrl: AppImages.jacket,
        description: 'Men | Outerwear | Premium genuine leather',
        isFavorite: false,
      ),
      Product(
        id: 'p8',
        title: 'Leather Handbag',
        category: 'Bags',
        price: 1799,
        stockQty: 12,
        imageUrl: AppImages.handbag,
        description: 'Women | Accessories | Stylish tote bag',
        isFavorite: false,
      ),
      Product(
        id: 'p9',
        title: 'Cotton Cap',
        category: 'Kids',
        price: 299,
        stockQty: 30,
        imageUrl: AppImages.cap,
        description: 'Unisex | Accessories | Adjustable baseball cap',
        isFavorite: false,
      ),
    ]);

    _categories.addAll([
      CategoryItem(title: 'Men', itemCount: 128, imageUrl: AppImages.catMen, isActive: true),
      CategoryItem(title: 'Women', itemCount: 164, imageUrl: AppImages.catWomen, isActive: true),
      CategoryItem(title: 'Kids', itemCount: 92, imageUrl: AppImages.catKids, isActive: true),
      CategoryItem(title: 'Footwear', itemCount: 76, imageUrl: AppImages.catFootwear, isActive: true),
      CategoryItem(title: 'Bottom wear', itemCount: 88, imageUrl: AppImages.catBottomwear, isActive: true),
      CategoryItem(title: 'Bags', itemCount: 54, imageUrl: AppImages.catBags, isActive: true),
    ]);

    // Initial mock orders
    _orders.addAll([
      OrderItem(
        id: '#VK20260727',
        customerName: 'Khushal Vamja',
        customerPhone: '+91 98765 43210',
        deliveryAddress: '12, Shivalik Residency, Kalawad Road, Rajkot, Gujarat - 360005',
        items: [
          CartItem(product: _products[0], selectedSize: 'L', selectedColor: Colors.blue, quantity: 2),
          CartItem(product: _products[2], selectedSize: '32', selectedColor: Colors.black, quantity: 1),
        ],
        totalAmount: 3097,
        status: 'Packed',
        orderDate: DateTime.now().subtract(const Duration(hours: 4)),
        paymentMethod: 'UPI',
      ),
      OrderItem(
        id: '#VK20260726',
        customerName: 'Riya Shah',
        customerPhone: '+91 98111 22233',
        deliveryAddress: '45, CG Road, Ahmedabad, Gujarat',
        items: [
          CartItem(product: _products[1], selectedSize: 'M', selectedColor: Colors.yellow, quantity: 1),
        ],
        totalAmount: 1299,
        status: 'New',
        orderDate: DateTime.now().subtract(const Duration(days: 1)),
        paymentMethod: 'Card',
      ),
      OrderItem(
        id: '#VK20260725',
        customerName: 'Aman Joshi',
        customerPhone: '+91 97222 33344',
        deliveryAddress: '102, Ring Road, Surat, Gujarat',
        items: [
          CartItem(product: _products[3], selectedSize: 'UK 9', selectedColor: Colors.red, quantity: 1),
        ],
        totalAmount: 2198,
        status: 'Shipped',
        orderDate: DateTime.now().subtract(const Duration(days: 2)),
        paymentMethod: 'COD',
      ),
    ]);
  }

  // --- Cart Actions ---
  void addToCart(Product product, {String size = 'L', Color color = Colors.blue, int quantity = 1}) {
    final existingIndex = _cart.indexWhere((item) => item.product.id == product.id && item.selectedSize == size);
    if (existingIndex >= 0) {
      _cart[existingIndex].quantity += quantity;
    } else {
      _cart.add(CartItem(product: product, selectedSize: size, selectedColor: color, quantity: quantity));
    }
    notifyListeners();
  }

  void removeFromCart(CartItem item) {
    _cart.remove(item);
    notifyListeners();
  }

  void updateCartQuantity(CartItem item, int delta) {
    item.quantity += delta;
    if (item.quantity <= 0) {
      _cart.remove(item);
    }
    notifyListeners();
  }

  void clearCart() {
    _cart.clear();
    notifyListeners();
  }

  // --- Wishlist Actions ---
  void toggleFavorite(Product product) {
    product.isFavorite = !product.isFavorite;
    notifyListeners();
  }

  void moveAllWishlistToCart() {
    for (var product in wishlist) {
      addToCart(product);
    }
    notifyListeners();
  }

  void clearWishlist() {
    for (var p in _products) {
      p.isFavorite = false;
    }
    notifyListeners();
  }

  // --- Order Placement ---
  OrderItem placeOrder({
    required String customerName,
    required String phone,
    required String address,
    required String paymentMethod,
  }) {
    final newOrderId = '#VK${DateTime.now().millisecondsSinceEpoch.toString().substring(5)}';
    final order = OrderItem(
      id: newOrderId,
      customerName: customerName,
      customerPhone: phone,
      deliveryAddress: address,
      items: List.from(_cart),
      totalAmount: cartTotal > 0 ? cartTotal : 3097,
      status: 'New',
      orderDate: DateTime.now(),
      paymentMethod: paymentMethod,
    );
    _orders.insert(0, order);
    _cart.clear();
    notifyListeners();
    return order;
  }

  // --- Admin Actions ---
  void updateOrderStatus(String orderId, String newStatus) {
    final index = _orders.indexWhere((o) => o.id == orderId);
    if (index >= 0) {
      _orders[index].status = newStatus;
      notifyListeners();
    }
  }

  void addProduct(Product newProduct) {
    _products.insert(0, newProduct);
    notifyListeners();
  }

  void deleteProduct(String productId) {
    _products.removeWhere((p) => p.id == productId);
    _cart.removeWhere((c) => c.product.id == productId);
    notifyListeners();
  }

  void toggleCategory(int index, bool active) {
    _categories[index].isActive = active;
    notifyListeners();
  }
}
