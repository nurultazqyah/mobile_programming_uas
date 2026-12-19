import 'package:flutter/material.dart';

void main() {
  runApp(const ShopCartApp());
}

class ShopCartApp extends StatelessWidget {
  const ShopCartApp({super.key});

  static const Color primaryPurple = Color(0xFF6A24D6);
  static const Color softPurple = Color(0xFFF3ECFF);
  static const Color shopeeOrange = Color(0xFFEE4D2D);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ShopCart',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryPurple,
          primary: primaryPurple,
          secondary: shopeeOrange,
          surface: Colors.white,
        ),
        scaffoldBackgroundColor: const Color(0xFFF8F7FB),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Color(0xFF1A1822),
          elevation: 0,
          centerTitle: false,
        ),
      ),
      builder: (context, child) {
        final appChild = child ?? const SizedBox.shrink();
        return LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth <= 600) return appChild;
            return Container(
              color: const Color(0xFF1E1B29),
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
              child: Container(
                width: 430,
                height: 860,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: const Color(0xFFF8F7FB),
                  borderRadius: BorderRadius.circular(38),
                  border: Border.all(color: const Color(0xFF3A354D), width: 8),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black45,
                      blurRadius: 32,
                      offset: Offset(0, 18),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Container(
                      height: 28,
                      color: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      child: Row(
                        children: [
                          const Text(
                            '9:41',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF1A1822),
                            ),
                          ),
                          const Spacer(),
                          Container(
                            width: 76,
                            height: 14,
                            decoration: BoxDecoration(
                              color: const Color(0xFF1A1822),
                              borderRadius: BorderRadius.circular(999),
                            ),
                          ),
                          const Spacer(),
                          const Icon(
                            Icons.wifi,
                            size: 14,
                            color: Color(0xFF1A1822),
                          ),
                          const SizedBox(width: 4),
                          const Icon(
                            Icons.battery_full,
                            size: 15,
                            color: Color(0xFF1A1822),
                          ),
                        ],
                      ),
                    ),
                    Expanded(child: appChild),
                  ],
                ),
              ),
            );
          },
        );
      },
      home: const SplashScreen(),
    );
  }
}

String formatRupiah(double amount) {
  final intVal = amount.round();
  final raw = intVal.toString();
  final buffer = StringBuffer();
  for (int i = 0; i < raw.length; i++) {
    if (i > 0 && (raw.length - i) % 3 == 0) {
      buffer.write('.');
    }
    buffer.write(raw[i]);
  }
  return 'Rp ${buffer.toString()}';
}

// ==================== MODEL ====================

class Product {
  final String id;
  final String name;
  final String category;
  final double price;
  final double rating;
  final int reviews;
  final int sold;
  final String imageUrl;
  final IconData fallbackIcon;
  final List<String> sizes;
  final List<Color> colors;
  final Map<String, String> specs;
  final bool isFlashSale;

  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.rating,
    required this.reviews,
    required this.sold,
    required this.imageUrl,
    required this.fallbackIcon,
    required this.sizes,
    required this.colors,
    required this.specs,
    this.isFlashSale = false,
  });
}

class CartItem {
  final Product product;
  int quantity;
  String? selectedSize;
  Color? selectedColor;

  CartItem({
    required this.product,
    this.quantity = 1,
    this.selectedSize,
    this.selectedColor,
  });

  double get subtotal => product.price * quantity;
}

class OrderRecord {
  final String id;
  final DateTime createdAt;
  final List<CartItem> items;
  final double subtotal;
  final double deliveryFee;
  final double tax;
  final double total;
  final String address;
  final String paymentMethod;
  String status;

  OrderRecord({
    required this.id,
    required this.createdAt,
    required this.items,
    required this.subtotal,
    required this.deliveryFee,
    required this.tax,
    required this.total,
    required this.address,
    required this.paymentMethod,
    this.status = 'Dikemas',
  });
}

// ==================== DATA CONTOH ====================

final List<Product> kProducts = [
  Product(
    id: 'p1',
    name: 'Sepatu Lari Sneakers',
    category: 'Fashion',
    price: 499000,
    rating: 4.8,
    reviews: 312,
    sold: 1420,
    imageUrl:
    'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=600&q=80',
    fallbackIcon: Icons.directions_run,
    sizes: ['39', '40', '41', '42', '43'],
    colors: [Colors.black87, const Color(0xFF6A24D6), Colors.blueGrey],
    specs: {
      'Bahan': 'Mesh & Sol Phylon',
      'Berat': '245g',
      'Penggunaan': 'Lari / Harian',
      'Garansi': '6 Bulan',
    },
    isFlashSale: true,
  ),
  Product(
    id: 'p2',
    name: 'Dell XPS 13',
    category: 'Elektronik',
    price: 15990000,
    rating: 4.6,
    reviews: 128,
    sold: 540,
    imageUrl:
    'https://images.unsplash.com/photo-1593642632823-8f785ba67e45?w=600&q=80',
    fallbackIcon: Icons.laptop_mac,
    sizes: ['13.4"'],
    colors: [Colors.grey.shade800, const Color(0xFFC0C0C0)],
    specs: {
      'Prosesor': 'Intel Core i7 Gen-13',
      'RAM': '16GB LPDDR5',
      'Penyimpanan': '512GB SSD',
      'Layar': '13.4" FHD+ InfinityEdge',
      'Grafis': 'Intel Iris Xe Graphics',
      'OS': 'Windows 11 Home',
    },
    isFlashSale: true,
  ),
  Product(
    id: 'p3',
    name: 'Ransel Laptop Anti Air',
    category: 'Fashion',
    price: 249000,
    rating: 4.7,
    reviews: 89,
    sold: 980,
    imageUrl:
    'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=600&q=80',
    fallbackIcon: Icons.backpack,
    sizes: ['15"', '16"'],
    colors: [Colors.black, const Color(0xFF3E3A52)],
    specs: {
      'Fitur': 'Tahan Air',
      'Kompartemen': 'Sleeve Laptop Empuk',
      'Kapasitas': '24L',
    },
  ),
  Product(
    id: 'p4',
    name: 'Mouse Wireless Ergonomis',
    category: 'Elektronik',
    price: 149000,
    rating: 4.5,
    reviews: 210,
    sold: 2300,
    imageUrl:
    'https://images.unsplash.com/photo-1527864550417-7fd91fc51a46?w=600&q=80',
    fallbackIcon: Icons.mouse,
    sizes: ['Standar'],
    colors: [Colors.black87, Colors.white],
    specs: {
      'Desain': 'Ergonomis',
      'Koneksi': '2.4GHz & Bluetooth',
      'Baterai': 'Hingga 12 Bulan',
    },
    isFlashSale: true,
  ),
  Product(
    id: 'p5',
    name: 'HP Pavilion 15',
    category: 'Elektronik',
    price: 11490000,
    rating: 4.4,
    reviews: 96,
    sold: 310,
    imageUrl:
    'https://images.unsplash.com/photo-1496181133206-80ce9b88a853?w=600&q=80',
    fallbackIcon: Icons.laptop,
    sizes: ['15.6"'],
    colors: [Colors.blueGrey, Colors.black54],
    specs: {
      'Prosesor': 'AMD Ryzen 7',
      'RAM': '16GB DDR4',
      'Penyimpanan': '512GB NVMe SSD',
      'OS': 'Windows 11 Home',
    },
  ),
];

// ==================== STATE TOKO ====================

class StoreController extends ChangeNotifier {
  final List<CartItem> cart = [
    CartItem(
      product: kProducts[0],
      quantity: 1,
      selectedSize: '41',
      selectedColor: const Color(0xFF6A24D6),
    ),
    CartItem(
      product: kProducts[2],
      quantity: 1,
      selectedSize: '15"',
      selectedColor: Colors.black,
    ),
  ];

  final Set<String> wishlistIds = {'p1', 'p2'};

  final List<OrderRecord> orders = [
    OrderRecord(
      id: 'INV-20261215-01',
      createdAt: DateTime(2026, 12, 15, 14, 30),
      items: [
        CartItem(
          product: kProducts[3],
          quantity: 1,
          selectedSize: 'Standar',
          selectedColor: Colors.black87,
        ),
      ],
      subtotal: 149000,
      deliveryFee: 15000,
      tax: 0,
      total: 164000,
      address: 'Jl. Pejanggik No. 12, Mataram',
      paymentMethod: 'ShopCartPay',
      status: 'Selesai',
    ),
  ];

  int get totalCartCount => cart.fold(0, (sum, item) => sum + item.quantity);

  double get subtotal => cart.fold(0.0, (sum, item) => sum + item.subtotal);

  double get deliveryFee => cart.isEmpty ? 0.0 : 15000;
  double get tax => subtotal * 0.0;
  double get grandTotal => subtotal + deliveryFee + tax;

  void addToCart(Product product, {String? size, Color? color, int qty = 1}) {
    final chosenSize = size ?? product.sizes.first;
    final chosenColor = color ?? product.colors.first;
    final index = cart.indexWhere(
          (e) =>
      e.product.id == product.id &&
          e.selectedSize == chosenSize &&
          e.selectedColor == chosenColor,
    );
    if (index >= 0) {
      cart[index].quantity += qty;
    } else {
      cart.add(
        CartItem(
          product: product,
          quantity: qty,
          selectedSize: chosenSize,
          selectedColor: chosenColor,
        ),
      );
    }
    notifyListeners();
  }

  void updateQty(int index, int delta) {
    if (index < 0 || index >= cart.length) return;
    final next = cart[index].quantity + delta;
    if (next <= 0) {
      cart.removeAt(index);
    } else {
      cart[index].quantity = next;
    }
    notifyListeners();
  }

  void removeItem(int index) {
    cart.removeAt(index);
    notifyListeners();
  }

  void toggleWishlist(String productId) {
    if (wishlistIds.contains(productId)) {
      wishlistIds.remove(productId);
    } else {
      wishlistIds.add(productId);
    }
    notifyListeners();
  }

  OrderRecord createOrder({
    required List<CartItem> items,
    required String address,
    required String paymentMethod,
    bool clearCartAfter = false,
  }) {
    final itemSubtotal = items.fold(0.0, (sum, e) => sum + e.subtotal);
    const fee = 15000.0;
    const taxAmt = 0.0;
    final totalAmt = itemSubtotal + fee + taxAmt;

    final now = DateTime.now();
    final record = OrderRecord(
      id: 'INV-${now.year}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}-${orders.length + 1}',
      createdAt: now,
      items: items
          .map(
            (e) => CartItem(
          product: e.product,
          quantity: e.quantity,
          selectedSize: e.selectedSize,
          selectedColor: e.selectedColor,
        ),
      )
          .toList(),
      subtotal: itemSubtotal,
      deliveryFee: fee,
      tax: taxAmt,
      total: totalAmt,
      address: address,
      paymentMethod: paymentMethod,
      status: 'Dikemas',
    );

    orders.insert(0, record);
    if (clearCartAfter) {
      cart.clear();
    }
    notifyListeners();
    return record;
  }

  void advanceOrderStatus(String orderId) {
    final idx = orders.indexWhere((o) => o.id == orderId);
    if (idx < 0) return;
    final current = orders[idx].status;
    if (current == 'Menunggu Pembayaran') {
      orders[idx].status = 'Dikemas';
    } else if (current == 'Dikemas') {
      orders[idx].status = 'Dikirim';
    } else if (current == 'Dikirim') {
      orders[idx].status = 'Selesai';
    }
    notifyListeners();
  }
}

// ==================== SPLASH SCREEN ====================

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 1200), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const MainShell()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF7B3AED), Color(0xFF4B14A8)],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Icon(
                Icons.shopping_bag_outlined,
                size: 72,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'ShopCart',
              style: TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Pengalaman Belanja Modern',
              style: TextStyle(color: Colors.white70, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}

// ==================== NAVIGASI UTAMA ====================

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  final StoreController store = StoreController();
  int currentIndex = 0;

  @override
  void dispose() {
    store.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: store,
      builder: (context, _) {
        final pages = [
          HomeScreen(
            store: store,
            onOpenCart: () => setState(() => currentIndex = 3),
            onOpenCategories: () => setState(() => currentIndex = 1),
          ),
          CategoriesScreen(store: store),
          OrdersScreen(store: store),
          CartScreen(
            store: store,
            onOrderPlaced: () => setState(() => currentIndex = 2),
          ),
          AccountScreen(
            store: store,
            onOpenOrders: () => setState(() => currentIndex = 2),
          ),
        ];

        return Scaffold(
          body: IndexedStack(index: currentIndex, children: pages),
          bottomNavigationBar: NavigationBar(
            selectedIndex: currentIndex,
            onDestinationSelected: (i) => setState(() => currentIndex = i),
            indicatorColor: ShopCartApp.softPurple,
            destinations: [
              const NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home, color: ShopCartApp.primaryPurple),
                label: 'Beranda',
              ),
              const NavigationDestination(
                icon: Icon(Icons.grid_view_outlined),
                selectedIcon: Icon(
                  Icons.grid_view,
                  color: ShopCartApp.primaryPurple,
                ),
                label: 'Kategori',
              ),
              NavigationDestination(
                icon: Badge(
                  isLabelVisible: store.orders.isNotEmpty,
                  label: Text('${store.orders.length}'),
                  backgroundColor: ShopCartApp.primaryPurple,
                  child: const Icon(Icons.receipt_long_outlined),
                ),
                selectedIcon: Badge(
                  isLabelVisible: store.orders.isNotEmpty,
                  label: Text('${store.orders.length}'),
                  backgroundColor: ShopCartApp.primaryPurple,
                  child: const Icon(
                    Icons.receipt_long,
                    color: ShopCartApp.primaryPurple,
                  ),
                ),
                label: 'Pesanan',
              ),
              NavigationDestination(
                icon: Badge(
                  isLabelVisible: store.totalCartCount > 0,
                  label: Text('${store.totalCartCount}'),
                  backgroundColor: ShopCartApp.shopeeOrange,
                  child: const Icon(Icons.shopping_cart_outlined),
                ),
                selectedIcon: Badge(
                  isLabelVisible: store.totalCartCount > 0,
                  label: Text('${store.totalCartCount}'),
                  backgroundColor: ShopCartApp.shopeeOrange,
                  child: const Icon(
                    Icons.shopping_cart,
                    color: ShopCartApp.primaryPurple,
                  ),
                ),
                label: 'Keranjang',
              ),
              const NavigationDestination(
                icon: Icon(Icons.person_outline),
                selectedIcon: Icon(
                  Icons.person,
                  color: ShopCartApp.primaryPurple,
                ),
                label: 'Akun',
              ),
            ],
          ),
        );
      },
    );
  }
}

// ==================== BERANDA ====================

class HomeScreen extends StatefulWidget {
  final StoreController store;
  final VoidCallback onOpenCart;
  final VoidCallback onOpenCategories;

  const HomeScreen({
    super.key,
    required this.store,
    required this.onOpenCart,
    required this.onOpenCategories,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final filtered = kProducts.where((p) {
      if (searchQuery.trim().isEmpty) return true;
      return p.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
          p.category.toLowerCase().contains(searchQuery.toLowerCase());
    }).toList();

    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
              child: Row(
                children: [
                  const Text(
                    'ShopCart',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF1A1822),
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: widget.onOpenCart,
                    icon: Badge(
                      isLabelVisible: widget.store.totalCartCount > 0,
                      label: Text('${widget.store.totalCartCount}'),
                      backgroundColor: ShopCartApp.shopeeOrange,
                      child: const Icon(Icons.shopping_bag_outlined),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Temukan\nProduk Terbaru',
                    style: TextStyle(
                      fontSize: 24,
                      height: 1.15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    onChanged: (v) => setState(() => searchQuery = v),
                    decoration: InputDecoration(
                      hintText: 'Cari produk, laptop, sepatu...',
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(vertical: 0),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(color: Colors.grey.shade200),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(color: Colors.grey.shade200),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      gradient: const LinearGradient(
                        colors: [Color(0xFF7B3AED), Color(0xFF4C17A8)],
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: ShopCartApp.shopeeOrange,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: const Text(
                                  'FLASH SALE',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                'Diskon s.d.\n40%',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 26,
                                  height: 1.05,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 8),
                              FilledButton(
                                style: FilledButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  foregroundColor: ShopCartApp.primaryPurple,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 6,
                                  ),
                                ),
                                onPressed: widget.onOpenCategories,
                                child: const Text('Belanja Sekarang'),
                              ),
                            ],
                          ),
                        ),
                        const Icon(
                          Icons.local_offer_rounded,
                          size: 74,
                          color: Colors.white70,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Rekomendasi Untukmu',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextButton(
                        onPressed: widget.onOpenCategories,
                        child: const Text('Lihat semua'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.68,
              ),
              delegate: SliverChildBuilderDelegate((context, index) {
                final product = filtered[index];
                return ProductCard(
                  product: product,
                  isWishlisted: widget.store.wishlistIds.contains(product.id),
                  onToggleWishlist: () =>
                      widget.store.toggleWishlist(product.id),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => ProductDetailScreen(
                        product: product,
                        store: widget.store,
                      ),
                    ),
                  ),
                );
              }, childCount: filtered.length),
            ),
          ),
        ],
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final Product product;
  final bool isWishlisted;
  final VoidCallback onToggleWishlist;
  final VoidCallback onTap;

  const ProductCard({
    super.key,
    required this.product,
    required this.isWishlisted,
    required this.onToggleWishlist,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(16),
                    ),
                    child: Container(
                      width: double.infinity,
                      color: const Color(0xFFF4F2F8),
                      child: Image.network(
                        product.imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Icon(
                          product.fallbackIcon,
                          size: 48,
                          color: ShopCartApp.primaryPurple,
                        ),
                      ),
                    ),
                  ),
                  if (product.isFlashSale)
                    Positioned(
                      top: 8,
                      left: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: ShopCartApp.shopeeOrange,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Text(
                          'Mall',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  Positioned(
                    top: 6,
                    right: 6,
                    child: CircleAvatar(
                      radius: 15,
                      backgroundColor: Colors.white.withValues(alpha: 0.9),
                      child: IconButton(
                        padding: EdgeInsets.zero,
                        onPressed: onToggleWishlist,
                        icon: Icon(
                          isWishlisted ? Icons.favorite : Icons.favorite_border,
                          size: 16,
                          color: isWishlisted
                              ? ShopCartApp.shopeeOrange
                              : Colors.grey.shade700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    formatRupiah(product.price),
                    style: const TextStyle(
                      color: ShopCartApp.primaryPurple,
                      fontWeight: FontWeight.w800,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.star, size: 13, color: Colors.amber),
                      const SizedBox(width: 2),
                      Text(
                        '${product.rating} (${product.reviews})',
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        '${product.sold} terjual',
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.grey.shade500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==================== DETAIL PRODUK ====================

class ProductDetailScreen extends StatefulWidget {
  final Product product;
  final StoreController store;

  const ProductDetailScreen({
    super.key,
    required this.product,
    required this.store,
  });

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  late String selectedSize;
  late Color selectedColor;
  int qty = 1;

  @override
  void initState() {
    super.initState();
    selectedSize = widget.product.sizes.first;
    selectedColor = widget.product.colors.first;
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.product;
    final isWishlisted = widget.store.wishlistIds.contains(p.id);

    return Scaffold(
      appBar: AppBar(
        title: Text(p.category),
        actions: [
          IconButton(
            onPressed: () {
              widget.store.toggleWishlist(p.id);
              setState(() {});
            },
            icon: Icon(
              isWishlisted ? Icons.favorite : Icons.favorite_border,
              color: isWishlisted ? ShopCartApp.shopeeOrange : null,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: Container(
              height: 250,
              color: const Color(0xFFF4F2F8),
              child: Image.network(
                p.imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Icon(
                  p.fallbackIcon,
                  size: 84,
                  color: ShopCartApp.primaryPurple,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            p.name,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            formatRupiah(p.price),
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: ShopCartApp.shopeeOrange,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              const Icon(Icons.star, size: 17, color: Colors.amber),
              const SizedBox(width: 4),
              Text('${p.rating} (${p.reviews} ulasan)'),
              const SizedBox(width: 12),
              Text(
                'Stok Tersedia • ${p.sold} terjual',
                style: const TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          const Text(
            'Ukuran / Varian',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: p.sizes.map((s) {
              final active = s == selectedSize;
              return ChoiceChip(
                label: Text(s),
                selected: active,
                onSelected: (_) => setState(() => selectedSize = s),
              );
            }).toList(),
          ),
          const SizedBox(height: 14),
          const Text('Warna', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Row(
            children: p.colors.map((c) {
              final active = c == selectedColor;
              return Padding(
                padding: const EdgeInsets.only(right: 10),
                child: GestureDetector(
                  onTap: () => setState(() => selectedColor = c),
                  child: Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: c,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: active
                            ? ShopCartApp.primaryPurple
                            : Colors.grey.shade300,
                        width: active ? 3 : 1,
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              const Text(
                'Jumlah',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const Spacer(),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () =>
                          setState(() => qty = qty > 1 ? qty - 1 : 1),
                      icon: const Icon(Icons.remove, size: 18),
                    ),
                    Text(
                      '$qty',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    IconButton(
                      onPressed: () => setState(() => qty++),
                      icon: const Icon(Icons.add, size: 18),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          const Text(
            'Spesifikasi',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Column(
              children: p.specs.entries
                  .map(
                    (e) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          e.key,
                          style: TextStyle(color: Colors.grey.shade600),
                        ),
                      ),
                      Text(
                        e.value,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
              )
                  .toList(),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border(top: BorderSide(color: Colors.grey.shade200)),
          ),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: ShopCartApp.primaryPurple,
                    side: const BorderSide(color: ShopCartApp.primaryPurple),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    widget.store.addToCart(
                      p,
                      size: selectedSize,
                      color: selectedColor,
                      qty: qty,
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${p.name} masuk ke keranjang'),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                  icon: const Icon(Icons.add_shopping_cart, size: 18),
                  label: const Text(
                    'Keranjang',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: ShopCartApp.shopeeOrange,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    final directItems = [
                      CartItem(
                        product: p,
                        quantity: qty,
                        selectedSize: selectedSize,
                        selectedColor: selectedColor,
                      ),
                    ];
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => CheckoutScreen(
                          store: widget.store,
                          items: directItems,
                          clearCartAfter: false,
                          onOrderSuccess: (order) {
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
                                builder: (_) => OrderPlacedScreen(
                                  order: order,
                                  onTrack: () {
                                    Navigator.of(context).pop();
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (_) => Scaffold(
                                          appBar: AppBar(
                                            title: const Text('Pesanan Saya'),
                                          ),
                                          body: AnimatedBuilder(
                                            animation: widget.store,
                                            builder: (context, _) =>
                                                OrdersListBody(
                                                  store: widget.store,
                                                ),
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    );
                  },
                  child: const Text(
                    'Beli Sekarang',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ==================== KATEGORI ====================

class CategoriesScreen extends StatelessWidget {
  final StoreController store;
  const CategoriesScreen({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    final cats = [
      ('Fashion', Icons.checkroom),
      ('Elektronik', Icons.headphones),
      ('Rumah Tangga', Icons.chair_outlined),
      ('Kecantikan', Icons.spa_outlined),
      ('Olahraga', Icons.sports_soccer),
    ];

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Kategori',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 14),
          ...cats.map(
                (c) => Container(
              margin: const EdgeInsets.only(bottom: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: ShopCartApp.softPurple,
                  child: Icon(c.$2, color: ShopCartApp.primaryPurple),
                ),
                title: Text(
                  c.$1,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  final items = kProducts
                      .where((p) => p.category.toLowerCase() == c.$1.toLowerCase())
                      .toList();
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => Scaffold(
                        appBar: AppBar(title: Text(c.$1)),
                        body: GridView.builder(
                          padding: const EdgeInsets.all(16),
                          gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 12,
                            crossAxisSpacing: 12,
                            childAspectRatio: 0.68,
                          ),
                          itemCount: items.isEmpty ? kProducts.length : items.length,
                          itemBuilder: (context, i) {
                            final p = items.isEmpty ? kProducts[i] : items[i];
                            return ProductCard(
                              product: p,
                              isWishlisted: store.wishlistIds.contains(p.id),
                              onToggleWishlist: () => store.toggleWishlist(p.id),
                              onTap: () => Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => ProductDetailScreen(
                                    product: p,
                                    store: store,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ==================== PESANAN SAYA ====================

class OrdersScreen extends StatelessWidget {
  final StoreController store;
  const OrdersScreen({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Text(
              'Pesanan Saya',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(child: OrdersListBody(store: store)),
        ],
      ),
    );
  }
}

class OrdersListBody extends StatelessWidget {
  final StoreController store;
  const OrdersListBody({super.key, required this.store});

  Color _statusColor(String status) {
    switch (status) {
      case 'Selesai':
        return Colors.green;
      case 'Dikirim':
        return ShopCartApp.primaryPurple;
      case 'Dikemas':
        return ShopCartApp.shopeeOrange;
      default:
        return Colors.grey.shade700;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (store.orders.isEmpty) {
      return const Center(child: Text('Belum ada pesanan.'));
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: store.orders.length,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, i) {
        final order = store.orders[i];
        final color = _statusColor(order.status);
        final canAdvance = order.status != 'Selesai';

        return Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    order.id,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      order.status,
                      style: TextStyle(
                        color: color,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const Divider(height: 18),
              ...order.items.map(
                    (item) => Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          '${item.product.name} (${item.selectedSize ?? '-'}) x${item.quantity}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        formatRupiah(item.subtotal),
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Alamat: ${order.address} • ${order.paymentMethod}',
                style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Text(
                    'Total: ${formatRupiah(order.total)}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      color: ShopCartApp.shopeeOrange,
                    ),
                  ),
                  const Spacer(),
                  if (canAdvance)
                    OutlinedButton(
                      onPressed: () => store.advanceOrderStatus(order.id),
                      child: Text(
                        order.status == 'Dikemas'
                            ? 'Simulasi Kirim'
                            : 'Konfirmasi Terima',
                      ),
                    ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

// ==================== KERANJANG & CHECKOUT ====================

class CartScreen extends StatelessWidget {
  final StoreController store;
  final VoidCallback onOrderPlaced;

  const CartScreen({
    super.key,
    required this.store,
    required this.onOrderPlaced,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Text(
              'Keranjang Saya',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: store.cart.isEmpty
                ? const Center(child: Text('Keranjang masih kosong.'))
                : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: store.cart.length,
              separatorBuilder: (context, index) =>
              const SizedBox(height: 10),
              itemBuilder: (context, i) {
                final item = store.cart[i];
                return Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          color: ShopCartApp.softPurple,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          item.product.fallbackIcon,
                          color: ShopCartApp.primaryPurple,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.product.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              'Varian: ${item.selectedSize ?? '-'}',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey.shade600,
                              ),
                            ),
                            Text(
                              formatRupiah(item.subtotal),
                              style: const TextStyle(
                                color: ShopCartApp.shopeeOrange,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Row(
                        children: [
                          IconButton(
                            onPressed: () => store.updateQty(i, -1),
                            icon: const Icon(Icons.remove_circle_outline),
                          ),
                          Text('${item.quantity}'),
                          IconButton(
                            onPressed: () => store.updateQty(i, 1),
                            icon: const Icon(Icons.add_circle_outline),
                          ),
                          IconButton(
                            onPressed: () => store.removeItem(i),
                            icon: const Icon(
                              Icons.delete_outline,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          if (store.cart.isNotEmpty)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: Colors.grey.shade200)),
              ),
              child: Column(
                children: [
                  _summaryRow('Subtotal', store.subtotal),
                  _summaryRow('Ongkir', store.deliveryFee),
                  const Divider(),
                  _summaryRow('Total', store.grandTotal, bold: true),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: ShopCartApp.shopeeOrange,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => CheckoutScreen(
                            store: store,
                            items: List<CartItem>.from(store.cart),
                            clearCartAfter: true,
                            onOrderSuccess: (order) {
                              Navigator.of(context).pushReplacement(
                                MaterialPageRoute(
                                  builder: (_) => OrderPlacedScreen(
                                    order: order,
                                    onTrack: () {
                                      Navigator.of(context).pop();
                                      onOrderPlaced();
                                    },
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      child: const Text(
                        'Checkout',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _summaryRow(String label, double value, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontWeight: bold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            formatRupiah(value),
            style: TextStyle(
              fontWeight: bold ? FontWeight.w800 : FontWeight.w600,
              color: bold ? ShopCartApp.shopeeOrange : null,
            ),
          ),
        ],
      ),
    );
  }
}

class CheckoutScreen extends StatefulWidget {
  final StoreController store;
  final List<CartItem> items;
  final bool clearCartAfter;
  final void Function(OrderRecord order) onOrderSuccess;

  const CheckoutScreen({
    super.key,
    required this.store,
    required this.items,
    required this.clearCartAfter,
    required this.onOrderSuccess,
  });

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  String paymentMethod = 'ShopCartPay';
  final TextEditingController addressController = TextEditingController(
    text: 'Jl. Pejanggik No. 12, Mataram',
  );

  @override
  void dispose() {
    addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final subtotal = widget.items.fold(0.0, (sum, item) => sum + item.subtotal);
    const deliveryFee = 15000.0;
    final total = subtotal + deliveryFee;

    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Alamat Pengiriman',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: addressController,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    isDense: true,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Ringkasan Barang',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                ...widget.items.map(
                      (item) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            '${item.product.name} (${item.selectedSize ?? '-'}) x${item.quantity}',
                          ),
                        ),
                        Text(formatRupiah(item.subtotal)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Metode Pembayaran',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                for (final option in const [
                  ('ShopCartPay', 'ShopCartPay (Gratis Ongkir)'),
                  ('Transfer Bank', 'Transfer Bank / Virtual Account'),
                  ('COD', 'COD (Bayar di Tempat)'),
                ])
                  RadioListTile<String>(
                    value: option.$1,
                    groupValue: paymentMethod,
                    title: Text(option.$2),
                    contentPadding: EdgeInsets.zero,
                    onChanged: (val) {
                      if (val != null) setState(() => paymentMethod = val);
                    },
                  ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border(top: BorderSide(color: Colors.grey.shade200)),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Total Pembayaran',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    Text(
                      formatRupiah(total),
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: ShopCartApp.shopeeOrange,
                      ),
                    ),
                  ],
                ),
              ),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: ShopCartApp.primaryPurple,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 22,
                    vertical: 14,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  final addr = addressController.text.trim().isEmpty
                      ? 'Jl. Pejanggik No. 12, Mataram'
                      : addressController.text.trim();
                  final order = widget.store.createOrder(
                    items: widget.items,
                    address: addr,
                    paymentMethod: paymentMethod,
                    clearCartAfter: widget.clearCartAfter,
                  );
                  widget.onOrderSuccess(order);
                },
                child: const Text(
                  'Buat Pesanan',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class OrderPlacedScreen extends StatelessWidget {
  final OrderRecord order;
  final VoidCallback onTrack;

  const OrderPlacedScreen({
    super.key,
    required this.order,
    required this.onTrack,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircleAvatar(
                radius: 44,
                backgroundColor: Color(0xFFE6F7EC),
                child: Icon(Icons.check, size: 48, color: Colors.green),
              ),
              const SizedBox(height: 20),
              const Text(
                'Pesanan Berhasil Dibuat!',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                'No. ${order.id}\nTotal ${formatRupiah(order.total)} sedang diproses.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey.shade600),
              ),
              const SizedBox(height: 28),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: ShopCartApp.primaryPurple,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: onTrack,
                  child: const Text('Lihat Pesanan Saya'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ==================== AKUN ====================

class AccountScreen extends StatelessWidget {
  final StoreController store;
  final VoidCallback onOpenOrders;

  const AccountScreen({
    super.key,
    required this.store,
    required this.onOpenOrders,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Akun',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          const ListTile(
            tileColor: Colors.white,
            leading: CircleAvatar(
              backgroundColor: ShopCartApp.softPurple,
              child: Icon(Icons.person, color: ShopCartApp.primaryPurple),
            ),
            title: Text(
              'Member ShopCart',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text('Tier Gold • Voucher Gratis Ongkir Tersedia'),
          ),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              leading: const Icon(Icons.inventory_2_outlined),
              title: const Text('Pesanan Saya'),
              subtitle: Text(
                '${store.orders.length} pesanan • Dikemas • Dikirim • Selesai',
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: onOpenOrders,
            ),
          ),
        ],
      ),
    );
  }
}
