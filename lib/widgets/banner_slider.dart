import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart' as carousel;
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class BannerSliderWidget extends StatefulWidget {
  const BannerSliderWidget({super.key});

  @override
  State<BannerSliderWidget> createState() => _BannerSliderWidgetState();
}

class _BannerSliderWidgetState extends State<BannerSliderWidget> {
  int _currentIndex = 0;

  final List<BannerItem> _banners = [
    BannerItem(
      image:
          'https://images.unsplash.com/photo-1607082350899-7e105aa886ae?w=800',
      title: 'Big Sale!',
      subtitle: 'Up to 50% off on electronics',
      buttonText: 'Shop Now',
      backgroundColor: const Color(0xFF2196F3),
    ),
    BannerItem(
      image:
          'https://images.unsplash.com/photo-1441986300917-64674bd600d8?w=800',
      title: 'New Arrivals',
      subtitle: 'Latest fashion trends',
      buttonText: 'Explore',
      backgroundColor: const Color(0xFF4CAF50),
    ),
    BannerItem(
      image: 'https://images.unsplash.com/photo-1556909114-f6e7ad7d3136?w=800',
      title: 'Home Essentials',
      subtitle: 'Everything for your home',
      buttonText: 'Discover',
      backgroundColor: const Color(0xFFFF9800),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        carousel.CarouselSlider(
          items: _banners.map((banner) => _buildBannerItem(banner)).toList(),
          options: carousel.CarouselOptions(
            height: 180,
            autoPlay: true,
            autoPlayInterval: const Duration(seconds: 4),
            autoPlayAnimationDuration: const Duration(milliseconds: 800),
            autoPlayCurve: Curves.fastOutSlowIn,
            enlargeCenterPage: true,
            viewportFraction: 0.9,
            aspectRatio: 16 / 9,
            onPageChanged: (index, reason) {
              setState(() {
                _currentIndex = index;
              });
            },
          ),
        ),
        const SizedBox(height: 16),
        AnimatedSmoothIndicator(
          activeIndex: _currentIndex,
          count: _banners.length,
          effect: const ExpandingDotsEffect(
            dotWidth: 8,
            dotHeight: 8,
            activeDotColor: Color(0xFF2196F3),
            dotColor: Colors.grey,
            expansionFactor: 3,
          ),
        ),
      ],
    );
  }

  Widget _buildBannerItem(BannerItem banner) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            banner.backgroundColor,
            banner.backgroundColor.withOpacity(0.8),
          ],
        ),
      ),
      child: Stack(
        children: [
          // Background Image
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network(
              banner.image,
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.cover,
              opacity: const AlwaysStoppedAnimation(0.3),
            ),
          ),

          // Content
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  banner.title,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  banner.subtitle,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    // Handle banner click
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: banner.backgroundColor,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    banner.buttonText,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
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
}

class BannerItem {
  final String image;
  final String title;
  final String subtitle;
  final String buttonText;
  final Color backgroundColor;

  BannerItem({
    required this.image,
    required this.title,
    required this.subtitle,
    required this.buttonText,
    required this.backgroundColor,
  });
}
