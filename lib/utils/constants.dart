class AppConstants {
  static const String appName = 'ShopMate';
  static const String appVersion = '1.0.0';
  static const String appDescription = 'Your Ultimate Shopping Companion';

  // API URLs (for demo purposes)
  static const String baseUrl = 'https://api.shopmate.com';
  static const String apiVersion = '/api/v1';

  // Shared Preferences Keys
  static const String isFirstTimeKey = 'is_first_time';
  static const String userTokenKey = 'user_token';
  static const String userDataKey = 'user_data';
  static const String themeModeKey = 'theme_mode';
  static const String languageKey = 'language';
  static const String notificationsKey = 'notifications_enabled';

  // Default Values
  static const String defaultLanguage = 'en';
  static const bool defaultNotifications = true;
  static const String defaultThemeMode = 'light';

  // Error Messages
  static const String errorNetwork =
      'Network error. Please check your connection.';
  static const String errorServer = 'Server error. Please try again later.';
  static const String errorUnknown = 'Something went wrong. Please try again.';
  static const String errorEmptyField = 'This field cannot be empty';
  static const String errorInvalidEmail = 'Please enter a valid email';
  static const String errorWeakPassword =
      'Password must be at least 6 characters';

  // Success Messages
  static const String successLogin = 'Login successful!';
  static const String successRegister = 'Registration successful!';
  static const String successOrderPlaced = 'Order placed successfully!';
  static const String successItemAddedToCart = 'Item added to cart!';
  static const String successItemAddedToWishlist = 'Item added to wishlist!';
  static const String successProfileUpdated = 'Profile updated successfully!';

  // Validation Patterns
  static const String emailPattern = r'^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+';
  static const String phonePattern = r'^[0-9]{10,15}$';

  // Animation Durations
  static const Duration animationDurationShort = Duration(milliseconds: 200);
  static const Duration animationDurationMedium = Duration(milliseconds: 400);
  static const Duration animationDurationLong = Duration(milliseconds: 600);

  // Splash Screen
  static const Duration splashDuration = Duration(seconds: 3);

  // Pagination
  static const int itemsPerPage = 20;
  static const int maxPaginationPages = 5;

  // Categories
  static const List<String> categories = [
    'Electronics',
    'Clothing',
    'Home & Garden',
    'Sports',
    'Books',
    'Beauty',
    'Toys',
    'Automotive',
  ];
}
