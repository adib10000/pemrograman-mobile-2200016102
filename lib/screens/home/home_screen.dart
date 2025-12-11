import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shop_mate/providers/auth_provider.dart';
import 'package:shop_mate/providers/cart_provider.dart';
import 'package:shop_mate/providers/product_provider.dart';
import 'package:shop_mate/providers/wishlist_provider.dart';
import 'package:shop_mate/widgets/product_card.dart';
import 'package:shop_mate/widgets/banner_slider.dart';
import 'package:shop_mate/widgets/category_card.dart';
import 'package:badges/badges.dart' as badges;
import 'package:shop_mate/screens/catalog/catalog_screen.dart'
    as catalog_screen;
import 'package:shop_mate/screens/cart/cart_screen.dart' as cart_screen;
import 'package:shop_mate/screens/wishlist/wishlist_screen.dart'
    as wishlist_screen;
import 'package:shop_mate/screens/profile/profile_screen.dart'
    as profile_screen;

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeContent(),
    const catalog_screen.CatalogScreen(),
    const cart_screen.CartScreen(),
    const wishlist_screen.WishlistScreen(),
    const profile_screen.ProfileScreen(),
  ];

  @override
  void initState() {
    super.initState();
    // Load products when home screen is initialized
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final productProvider =
          Provider.of<ProductProvider>(context, listen: false);
      final cartProvider = Provider.of<CartProvider>(context, listen: false);
      final wishlistProvider =
          Provider.of<WishlistProvider>(context, listen: false);
      final authProvider = Provider.of<AuthProvider>(context, listen: false);

      productProvider.loadProducts();

      // Rehydrate persisted providers after products loaded
      () async {
        await cartProvider.loadFromPrefs(productProvider);
        await wishlistProvider.loadFromPrefs(productProvider);
        await authProvider.loadFromPrefs();
      }();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Theme.of(context).primaryColor,
        unselectedItemColor: Colors.grey,
        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.category_outlined),
            activeIcon: Icon(Icons.category),
            label: 'Catalog',
          ),
          BottomNavigationBarItem(
            icon: Consumer<CartProvider>(
              builder: (context, cartProvider, child) {
                return badges.Badge(
                  badgeContent: Text(
                    cartProvider.itemCount.toString(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                    ),
                  ),
                  showBadge: cartProvider.itemCount > 0,
                  child: const Icon(Icons.shopping_cart_outlined),
                );
              },
            ),
            activeIcon: Consumer<CartProvider>(
              builder: (context, cartProvider, child) {
                return badges.Badge(
                  badgeContent: Text(
                    cartProvider.itemCount.toString(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                    ),
                  ),
                  showBadge: cartProvider.itemCount > 0,
                  child: const Icon(Icons.shopping_cart),
                );
              },
            ),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Consumer<WishlistProvider>(
              builder: (context, wishlistProvider, child) {
                return badges.Badge(
                  badgeContent: Text(
                    wishlistProvider.itemCount.toString(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                    ),
                  ),
                  showBadge: wishlistProvider.itemCount > 0,
                  child: const Icon(Icons.favorite_outline),
                );
              },
            ),
            activeIcon: Consumer<WishlistProvider>(
              builder: (context, wishlistProvider, child) {
                return badges.Badge(
                  badgeContent: Text(
                    wishlistProvider.itemCount.toString(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                    ),
                  ),
                  showBadge: wishlistProvider.itemCount > 0,
                  child: const Icon(Icons.favorite),
                );
              },
            ),
            label: 'Wishlist',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// Home Content Widget
class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProductProvider>(context);
    final user = Provider.of<AuthProvider>(context).user;

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hello, ${user?.name ?? 'User'}!',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              'Welcome to ShopMate',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              // Handle notifications
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search Bar
            Container(
              margin: const EdgeInsets.only(bottom: 24),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search products...',
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: Colors.grey[100],
                ),
                onTap: () {
                  Navigator.pushNamed(context, '/catalog');
                },
              ),
            ),

            // Banner Slider
            const BannerSliderWidget(),
            const SizedBox(height: 32),

            // Categories
            _buildSectionTitle('Categories', onSeeAll: () {
              Navigator.pushNamed(context, '/catalog');
            }),
            const SizedBox(height: 16),
            SizedBox(
              height: 120,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: productProvider.allProducts.length > 6
                    ? 6
                    : productProvider.allProducts.length,
                itemBuilder: (context, index) {
                  final categories = [
                    'electronics',
                    'fashion',
                    'home',
                    'accessories',
                    'sports',
                    'health'
                  ];
                  final category = categories[index % categories.length];
                  return CategoryCard(
                    category: category,
                    onTap: () {
                      productProvider.filterByCategory(category);
                      Navigator.pushNamed(context, '/catalog');
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: 32),

            // Best Sellers (match Recommended tile sizing)
            _buildSectionTitle('Best Sellers', onSeeAll: () {
              Navigator.pushNamed(context, '/catalog');
            }),
            const SizedBox(height: 16),
            SizedBox(
              height: 360,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: productProvider.getBestSellers().length > 5
                    ? 5
                    : productProvider.getBestSellers().length,
                itemBuilder: (context, index) {
                  final product = productProvider.getBestSellers()[index];
                  return Container(
                    width: 240,
                    margin: const EdgeInsets.only(right: 16),
                    child: ProductCard(product: product),
                  );
                },
              ),
            ),
            const SizedBox(height: 32),

            // Recommended Products
            _buildSectionTitle('Recommended for You', onSeeAll: () {
              Navigator.pushNamed(context, '/catalog');
            }),
            const SizedBox(height: 16),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 240,
                childAspectRatio: 0.68,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: productProvider.getRecommendedProducts().length > 4
                  ? 4
                  : productProvider.getRecommendedProducts().length,
              itemBuilder: (context, index) {
                final product = productProvider.getRecommendedProducts()[index];
                return ProductCard(product: product);
              },
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, {required VoidCallback onSeeAll}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        TextButton(
          onPressed: onSeeAll,
          child: const Text(
            'See All',
            style: TextStyle(
              color: Color(0xFF2196F3),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}

// The actual tab screens are provided by separate files and imported above.
