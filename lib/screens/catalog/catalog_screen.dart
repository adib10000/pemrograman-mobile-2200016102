import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
// removed unused import
import 'package:shop_mate/providers/product_provider.dart';
import 'package:shop_mate/widgets/product_card.dart';
import 'package:shop_mate/utils/constants.dart';

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  final TextEditingController _searchController = TextEditingController();
  bool _showFilters = false;
  RangeValues _priceRange = const RangeValues(0, 999999);
  double _minRating = 0;
  String _selectedCategory = '';
  String _sortBy = 'newest';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProductProvider>().loadProducts();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Catalog'),
        actions: [
          IconButton(
            icon:
                Icon(_showFilters ? Icons.filter_list_off : Icons.filter_list),
            onPressed: () {
              setState(() {
                _showFilters = !_showFilters;
              });
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search products...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.grey[100],
              ),
              onChanged: (value) {
                context.read<ProductProvider>().searchProducts(value);
              },
            ),
          ),

          // Filters Panel
          if (_showFilters) _buildFiltersPanel(),

          // Sort Options
          _buildSortOptions(),

          // Products Grid
          Expanded(
            child: Consumer<ProductProvider>(
              builder: (context, productProvider, child) {
                // Show all products by default (matches Home). When the user
                // has active search/filters, show filtered results instead.
                final hasActiveFilters = _searchController.text.isNotEmpty ||
                    _showFilters ||
                    _selectedCategory.isNotEmpty ||
                    _minRating > 0 ||
                    _priceRange.start > 0 ||
                    _priceRange.end < 999999;

                final displayList = hasActiveFilters
                    ? productProvider.products
                    : productProvider.allProducts;

                if (displayList.isEmpty) {
                  return const Center(
                    child: Text('No products found'),
                  );
                }

                return LayoutBuilder(
                  builder: (context, constraints) {
                    final width = constraints.maxWidth;
                    // Adjust breakpoint as needed: >=800px -> 3 columns (tablet), otherwise 2
                    final crossAxisCount = width >= 800 ? 3 : 2;
                    return GridView.builder(
                      padding: const EdgeInsets.all(16),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: crossAxisCount,
                        childAspectRatio: 0.68,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                      ),
                      itemCount: displayList.length,
                      itemBuilder: (context, index) {
                        final product = displayList[index];
                        return ProductCard(
                          product: product,
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              '/product-detail',
                              arguments: product,
                            );
                          },
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFiltersPanel() {
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Filters',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),

          // Category Filter
          const Text('Category'),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: [
              FilterChip(
                label: const Text('All'),
                selected: _selectedCategory.isEmpty,
                onSelected: (selected) {
                  setState(() {
                    _selectedCategory = '';
                  });
                  context.read<ProductProvider>().filterByCategory('');
                },
              ),
              ...AppConstants.categories.map((category) {
                return FilterChip(
                  label: Text(category),
                  selected: _selectedCategory == category,
                  onSelected: (selected) {
                    setState(() {
                      _selectedCategory = selected ? category : '';
                    });
                    context
                        .read<ProductProvider>()
                        .filterByCategory(selected ? category : '');
                  },
                );
              }),
            ],
          ),

          const SizedBox(height: 16),

          // Price Range
          const Text('Price Range'),
          RangeSlider(
            values: _priceRange,
            min: 0,
            max: 999999,
            divisions: 100,
            labels: RangeLabels(
              'Rp ${_priceRange.start.toInt()}',
              'Rp ${_priceRange.end.toInt()}',
            ),
            onChanged: (values) {
              setState(() {
                _priceRange = values;
              });
              context.read<ProductProvider>().filterByPriceRange(
                    values.start,
                    values.end,
                  );
            },
          ),

          const SizedBox(height: 16),

          // Rating Filter
          const Text('Minimum Rating'),
          Slider(
            value: _minRating,
            min: 0,
            max: 5,
            divisions: 5,
            label: _minRating.toString(),
            onChanged: (value) {
              setState(() {
                _minRating = value;
              });
              context.read<ProductProvider>().filterByRating(value);
            },
          ),

          const SizedBox(height: 16),

          // Clear Filters Button
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {
                setState(() {
                  _selectedCategory = '';
                  _priceRange = const RangeValues(0, 999999);
                  _minRating = 0;
                  _searchController.clear();
                });
                context.read<ProductProvider>().clearFilters();
              },
              child: const Text('Clear All Filters'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSortOptions() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          const Text('Sort by:'),
          const SizedBox(width: 8),
          DropdownButton<String>(
            value: _sortBy,
            items: const [
              DropdownMenuItem(value: 'newest', child: Text('Newest')),
              DropdownMenuItem(
                  value: 'price_low', child: Text('Price: Low to High')),
              DropdownMenuItem(
                  value: 'price_high', child: Text('Price: High to Low')),
              DropdownMenuItem(value: 'rating', child: Text('Rating')),
            ],
            onChanged: (value) {
              if (value != null) {
                setState(() {
                  _sortBy = value;
                });
                context.read<ProductProvider>().sortProducts(value);
              }
            },
          ),
        ],
      ),
    );
  }
}
