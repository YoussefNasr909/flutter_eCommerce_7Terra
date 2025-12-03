import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

/// ----- COLOR PALETTE FOR 7Terra -----
/// Platinum   #E7ECEF
/// Dusk Blue  #274C77
/// Steel Blue #6096BA
/// Icy Blue   #A3CEF1
/// Grey Olive #8B8C89
const Color kPlatinum = Color(0xFFE7ECEF);
const Color kDuskBlue = Color(0xFF274C77);
const Color kSteelBlue = Color(0xFF6096BA);
const Color kIcyBlue = Color(0xFFA3CEF1);
const Color kGreyOlive = Color(0xFF8B8C89);

/// Simple model for a product
class Product {
  final int id;
  final String name;
  final String description;
  final double price;
  final String category;
  final String brand;
  final String imagePath;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    required this.brand,
    required this.imagePath,
  });
}

/// Item inside the cart (product + quantity)
class CartItem {
  final Product product;
  int quantity;

  CartItem({
    required this.product,
    this.quantity = 1,
  });
}

/// Cart that notifies listeners when it changes
class Cart extends ChangeNotifier {
  /// Key: product id, Value: CartItem
  final Map<int, CartItem> _items = {};

  List<CartItem> get items => _items.values.toList();

  void add(Product product) {
    if (_items.containsKey(product.id)) {
      _items[product.id]!.quantity++;
    } else {
      _items[product.id] = CartItem(product: product);
    }
    notifyListeners(); // tells UI to update
  }

  /// Remove a single quantity of this product
  void removeOne(Product product) {
    if (!_items.containsKey(product.id)) return;
    final item = _items[product.id]!;
    if (item.quantity > 1) {
      item.quantity--;
    } else {
      _items.remove(product.id);
    }
    notifyListeners();
  }

  /// Remove the product completely from cart
  void removeProduct(Product product) {
    _items.remove(product.id);
    notifyListeners();
  }

  double get totalPrice {
    double total = 0;
    for (final item in _items.values) {
      total += item.product.price * item.quantity;
    }
    return total;
  }

  /// Total item count (sum of quantities)
  int get itemCount {
    int count = 0;
    for (final item in _items.values) {
      count += item.quantity;
    }
    return count;
  }
}

/// The root widget of our app
class MyApp extends StatelessWidget {
  MyApp({super.key});

  // One shared cart for the whole app
  final Cart cart = Cart();

  // Our electronics product list (hard-coded)
  final List<Product> products = [
    Product(
      id: 1,
      name: "Redragon M908 Mouse",
      description:
      "High-precision gaming mouse from Redragon with many buttons.",
      price: 599.00,
      category: "Peripherals",
      brand: "Redragon",
      imagePath: "images/mouse.png",
    ),
    Product(
      id: 2,
      name: "Logitech G502 HERO",
      description: "Popular Logitech gaming mouse with HERO sensor.",
      price: 899.00,
      category: "Peripherals",
      brand: "Logitech",
      imagePath: "images/logitech-mouse.png",
    ),
    Product(
      id: 3,
      name: "Razer DeathAdder V2",
      description: "Comfortable Razer gaming mouse with great accuracy.",
      price: 1100.00,
      category: "Peripherals",
      brand: "Razer",
      imagePath: "images/razer-mouse.png",
    ),
    Product(
      id: 4,
      name: "Corsair K70 Keyboard",
      description: "Mechanical Corsair keyboard with RGB lighting.",
      price: 2000.00,
      category: "Peripherals",
      brand: "Corsair",
      imagePath: "images/keyboard.png",
    ),
    Product(
      id: 6,
      name: "Samsung 970 EVO 1TB",
      description: "Fast 1TB SSD from Samsung for better performance.",
      price: 3299.00,
      category: "Storage",
      brand: "Samsung",
      imagePath: "images/ssd.png",
    ),
    Product(
      id: 9,
      name: "Samsung Galaxy A14",
      description: "Affordable Samsung smartphone with a large display.",
      price: 3999.00,
      category: "Phones",
      brand: "Samsung",
      imagePath: "images/phone.png",
    ),
    Product(
      id: 11,
      name: "Apple AirPods Pro",
      description: "Noise-cancelling wireless earphones from Apple.",
      price: 7999.00,
      category: "Audio",
      brand: "Apple",
      imagePath: "images/airpods.png",
    ),
    Product(
      id: 16,
      name: "ASUS TUF 27 Monitor",
      description: "27-inch ASUS TUF gaming monitor.",
      price: 1100.00,
      category: "Monitors",
      brand: "Asus",
      imagePath: "images/asus-monitor.png",
    ),
    Product(
      id: 17,
      name: "Dell UltraSharp 4K",
      description: "Sharp 4K Dell monitor for work and media.",
      price: 14999.00,
      category: "Monitors",
      brand: "Dell",
      imagePath: "images/dell-monitor.png",
    ),
    Product(
      id: 22,
      name: "USB-C Cable",
      description: "Simple USB-C charging and data cable.",
      price: 120.00,
      category: "Accessories",
      brand: "Generic",
      imagePath: "images/usb-cable.png",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '7Terra',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: kSteelBlue,
          primary: kSteelBlue,
          secondary: kIcyBlue,
          background: kPlatinum, // yes, we keep background (even if warned)
        ),
        scaffoldBackgroundColor: kPlatinum,
        appBarTheme: const AppBarTheme(
          backgroundColor: kDuskBlue,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 3,
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: kSteelBlue,
          foregroundColor: Colors.white,
        ),
        snackBarTheme: const SnackBarThemeData(
          backgroundColor: kDuskBlue,
          contentTextStyle: TextStyle(color: Colors.white),
        ),
        textTheme: const TextTheme(
          titleLarge: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.5,
          ),
          bodyMedium: TextStyle(
            fontSize: 14,
            height: 1.4,
          ),
          labelLarge: TextStyle(
            fontWeight: FontWeight.w600,
            letterSpacing: 0.3,
          ),
        ),
      ),
      // First screen to show
      home: ProductListScreen(
        products: products,
        cart: cart,
      ),
    );
  }
}

/// Helper: simple fade + slide transition between screens
Route _buildPageRoute(Widget page) {
  return PageRouteBuilder(
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
      );
      return FadeTransition(
        opacity: curved,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0.0, 0.05),
            end: Offset.zero,
          ).animate(curved),
          child: child,
        ),
      );
    },
  );
}

/// A cart icon with a small red badge showing item count
class CartIcon extends StatelessWidget {
  final Cart cart;
  final VoidCallback onPressed;

  const CartIcon({
    super.key,
    required this.cart,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: cart,
      builder: (context, child) {
        final count = cart.itemCount;
        return Stack(
          clipBehavior: Clip.none,
          children: [
            IconButton(
              icon: const Icon(Icons.shopping_cart),
              onPressed: onPressed,
            ),
            if (count > 0)
              Positioned(
                right: 4,
                top: 4,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  constraints: const BoxConstraints(
                    minWidth: 18,
                    minHeight: 18,
                  ),
                  child: Text(
                    '$count',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

/// SCREEN 1: Shows a list of products
class ProductListScreen extends StatelessWidget {
  final List<Product> products;
  final Cart cart;

  const ProductListScreen({
    super.key,
    required this.products,
    required this.cart,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('7Terra eShop'),
        actions: [
          CartIcon(
            cart: cart,
            onPressed: () {
              // Go to Cart screen
              Navigator.push(
                context,
                _buildPageRoute(CartScreen(cart: cart)),
              );
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            _buildPageRoute(CartScreen(cart: cart)),
          );
        },
        icon: const Icon(Icons.shopping_cart),
        label: const Text('View Cart'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView.builder(
          itemCount: products.length,
          itemBuilder: (context, index) {
            final product = products[index];

            return Card(
              color: Colors.white,
              margin: const EdgeInsets.symmetric(vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(
                  color: kGreyOlive.withOpacity(0.4),
                ),
              ),
              elevation: 1.5,
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () {
                  // Go to Product Detail screen for this product
                  Navigator.push(
                    context,
                    _buildPageRoute(
                      ProductDetailScreen(
                        product: product,
                        cart: cart,
                      ),
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          product.imagePath,
                          width: 72,
                          height: 72,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              product.name,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.3,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${product.brand} • ${product.category}',
                              style: TextStyle(
                                fontSize: 13,
                                color: kGreyOlive.withOpacity(0.9),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                Text(
                                  'EGP ${product.price.toStringAsFixed(2)}',
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                    color: kDuskBlue,
                                  ),
                                ),
                                const Spacer(),
                                IconButton(
                                  icon: const Icon(Icons.add_shopping_cart),
                                  color: kSteelBlue,
                                  onPressed: () {
                                    cart.add(product);
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                            '${product.name} added to cart'),
                                        duration:
                                        const Duration(milliseconds: 800),
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

/// SCREEN 2: Shows details about a single product
class ProductDetailScreen extends StatelessWidget {
  final Product product;
  final Cart cart;

  const ProductDetailScreen({
    super.key,
    required this.product,
    required this.cart,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(product.name),
        actions: [
          CartIcon(
            cart: cart,
            onPressed: () {
              Navigator.push(
                context,
                _buildPageRoute(CartScreen(cart: cart)),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  product.imagePath,
                  width: double.infinity,
                  height: 220,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              product.name,
              style: textTheme.titleLarge,
            ),
            const SizedBox(height: 4),
            Text(
              '${product.brand} • ${product.category}',
              style: TextStyle(
                fontSize: 14,
                color: kGreyOlive.withOpacity(0.9),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'EGP ${product.price.toStringAsFixed(2)}',
              style: const TextStyle(
                fontSize: 20,
                color: kDuskBlue,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              product.description,
              style: textTheme.bodyMedium,
            ),
            const Spacer(),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.pop(context); // back to product list
                    },
                    child: const Text('Back to Products'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        _buildPageRoute(CartScreen(cart: cart)),
                      );
                    },
                    child: const Text('Go to Cart'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  cart.add(product);

                  // Show a small message at the bottom
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${product.name} added to cart'),
                      duration: const Duration(seconds: 1),
                    ),
                  );
                },
                child: const Text('Add to Cart'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// SCREEN 3: Shows cart items and total price
class CartScreen extends StatelessWidget {
  final Cart cart;

  const CartScreen({
    super.key,
    required this.cart,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Cart'),
        actions: [
          CartIcon(
            cart: cart,
            onPressed: () {},
          ),
        ],
      ),
      body: AnimatedBuilder(
        animation: cart,
        builder: (context, child) {
          final cartItems = cart.items;

          if (cartItems.isEmpty) {
            return const Center(
              child: Text('Your cart is empty'),
            );
          }

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: cartItems.length,
                  itemBuilder: (context, index) {
                    final cartItem = cartItems[index];
                    final item = cartItem.product;

                    return Card(
                      color: Colors.white,
                      margin: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(
                          color: kGreyOlive.withOpacity(0.3),
                        ),
                      ),
                      elevation: 1,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.asset(
                                item.imagePath,
                                width: 60,
                                height: 60,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.name,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '${item.brand} • ${item.category}',
                                    style: TextStyle(
                                      fontSize: 13,
                                      color:
                                      kGreyOlive.withOpacity(0.9),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'EGP ${item.price.toStringAsFixed(2)} each',
                                    style: const TextStyle(
                                      fontSize: 13,
                                      color: kDuskBlue,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    IconButton(
                                      icon: const Icon(
                                        Icons.remove_circle_outline,
                                      ),
                                      onPressed: () {
                                        cart.removeOne(item);
                                      },
                                    ),
                                    Text(
                                      '${cartItem.quantity}',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    IconButton(
                                      icon: const Icon(
                                        Icons.add_circle_outline,
                                      ),
                                      onPressed: () {
                                        cart.add(item);
                                      },
                                    ),
                                  ],
                                ),
                                TextButton.icon(
                                  onPressed: () {
                                    cart.removeProduct(item);
                                  },
                                  icon: const Icon(
                                    Icons.delete_outline,
                                    size: 18,
                                  ),
                                  label: const Text('Remove'),
                                  style: TextButton.styleFrom(
                                    foregroundColor: Colors.red.shade700,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Total: EGP ${cart.totalPrice.toStringAsFixed(2)}',
                      style: textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    OutlinedButton(
                      onPressed: () {
                        Navigator.pop(context); // back to previous screen
                      },
                      child: const Text('Continue Shopping'),
                    ),
                    const SizedBox(height: 8),
                    ElevatedButton(
                      onPressed: () {
                        // Very simple "order placed" dialog
                        showDialog(
                          context: context,
                          builder: (context) {
                            return AlertDialog(
                              title: const Text('Order placed'),
                              content: const Text(
                                  'Thank you for your purchase!'),
                              actions: [
                                TextButton(
                                  onPressed: () {
                                    Navigator.of(context)
                                        .pop(); // close dialog
                                  },
                                  child: const Text('OK'),
                                ),
                              ],
                            );
                          },
                        );
                      },
                      child: const Text('Place Order'),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
