/// App-wide constants.
class AppConstants {
  AppConstants._();

  // App info
  static const String appName = 'Wandr';
  static const String appTagline = 'Discover · Plan · Explore';

  // Animation durations
  static const Duration quickAnimation = Duration(milliseconds: 200);
  static const Duration normalAnimation = Duration(milliseconds: 350);
  static const Duration slowAnimation = Duration(milliseconds: 500);

  // Paddings
  static const double paddingXS = 4.0;
  static const double paddingSM = 8.0;
  static const double paddingMD = 16.0;
  static const double paddingLG = 24.0;
  static const double paddingXL = 32.0;

  // Border radii
  static const double radiusSM = 8.0;
  static const double radiusMD = 12.0;
  static const double radiusLG = 16.0;
  static const double radiusXL = 24.0;

  // Categories
  static const List<String> categories = [
    'All',
    'Beach',
    'Mountains',
    'City',
    'Adventure',
    'Cultural',
    'Island',
  ];

  // Expense categories
  static const List<String> expenseCategories = [
    'Food',
    'Transport',
    'Hotel',
    'Activities',
    'Shopping',
    'Other',
  ];

  // Placeholder image URLs (Unsplash)
  static const List<String> placeholderImages = [
    'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=800',
    'https://images.unsplash.com/photo-1476514525535-07fb3b4ae5f1?w=800',
    'https://images.unsplash.com/photo-1469474968028-56623f02e42e?w=800',
    'https://images.unsplash.com/photo-1501785888041-af3ef285b470?w=800',
    'https://images.unsplash.com/photo-1433838552652-f9a46b332c40?w=800',
  ];
}
