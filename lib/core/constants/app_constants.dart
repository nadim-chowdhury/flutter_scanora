/// Application-wide constants
class AppConstants {
  AppConstants._();

  // App Info
  static const String appName = 'Scanora';
  static const String appVersion = '1.0.0';
  static const String appTagline = 'AI-Powered Photo Editing';

  // API Configuration
  static const String baseUrl = 'https://api.scanora.com';
  static const String apiVersion = 'v1';
  static const Duration apiTimeout = Duration(seconds: 30);

  // Storage Keys
  static const String themeKey = 'theme_mode';
  static const String userPrefsKey = 'user_preferences';
  static const String processedImagesKey = 'processed_images';
  static const String subscriptionKey = 'subscription_status';

  // Hive Box Names
  static const String settingsBox = 'settings';
  static const String imagesBox = 'images';
  static const String cacheBox = 'cache';

  // Image Processing
  static const int maxImageSize = 4096; // Max width/height in pixels
  static const int imageQuality = 90; // JPEG quality 0-100
  static const List<String> supportedFormats = ['jpg', 'jpeg', 'png', 'webp'];

  // Subscription Plans
  static const String freeTrialDays = '7';
  static const String monthlyPlanId = 'scanora_monthly';
  static const String yearlyPlanId = 'scanora_yearly';

  // Ad Configuration
  static const String adUnitIdBanner = 'ca-app-pub-3940256099942544/6300978111'; // Test ID
  static const String adUnitIdInterstitial = 'ca-app-pub-3940256099942544/1033173712'; // Test ID
  static const String adUnitIdRewarded = 'ca-app-pub-3940256099942544/5224354917'; // Test ID

  // Feature Limits (Free Tier)
  static const int freeProcessingLimit = 5; // Per day
  static const int premiumProcessingLimit = -1; // Unlimited

  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);

  // UI Constants
  static const double borderRadius = 16.0;
  static const double cardElevation = 0.0;
  static const double glassBlur = 10.0;
  static const double glassOpacity = 0.2;
}
