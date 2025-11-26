import 'package:hive_flutter/hive_flutter.dart';
import '../../core/constants/app_constants.dart';
import '../../models/processed_image.dart';

/// Local storage service using Hive
class StorageService {
  late Box<dynamic> _settingsBox;
  late Box<ProcessedImage> _imagesBox;
  late Box<dynamic> _cacheBox;

  /// Initialize Hive and open boxes
  Future<void> init() async {
    await Hive.initFlutter();

    // Register adapters
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(ProcessedImageAdapter());
    }

    // Open boxes
    _settingsBox = await Hive.openBox(AppConstants.settingsBox);
    _imagesBox = await Hive.openBox<ProcessedImage>(AppConstants.imagesBox);
    _cacheBox = await Hive.openBox(AppConstants.cacheBox);
  }

  // Settings operations
  Future<void> saveSetting(String key, dynamic value) async {
    await _settingsBox.put(key, value);
  }

  T? getSetting<T>(String key, {T? defaultValue}) {
    return _settingsBox.get(key, defaultValue: defaultValue) as T?;
  }

  Future<void> deleteSetting(String key) async {
    await _settingsBox.delete(key);
  }

  // Processed images operations
  Future<void> saveProcessedImage(ProcessedImage image) async {
    await _imagesBox.put(image.id, image);
  }

  ProcessedImage? getProcessedImage(String id) {
    return _imagesBox.get(id);
  }

  List<ProcessedImage> getAllProcessedImages() {
    return _imagesBox.values.toList();
  }

  Future<void> deleteProcessedImage(String id) async {
    await _imagesBox.delete(id);
  }

  Future<void> clearAllProcessedImages() async {
    await _imagesBox.clear();
  }

  // Cache operations
  Future<void> cacheData(String key, dynamic value) async {
    await _cacheBox.put(key, value);
  }

  T? getCachedData<T>(String key) {
    return _cacheBox.get(key) as T?;
  }

  Future<void> clearCache() async {
    await _cacheBox.clear();
  }

  // Theme mode
  Future<void> saveThemeMode(String mode) async {
    await saveSetting(AppConstants.themeKey, mode);
  }

  String getThemeMode() {
    return getSetting<String>(AppConstants.themeKey, defaultValue: 'system') ??
        'system';
  }

  // Subscription status
  Future<void> saveSubscriptionStatus(bool isPremium) async {
    await saveSetting(AppConstants.subscriptionKey, isPremium);
  }

  bool getSubscriptionStatus() {
    return getSetting<bool>(AppConstants.subscriptionKey, defaultValue: false) ??
        false;
  }

  // Processing count (for free tier limit)
  Future<void> incrementProcessingCount() async {
    final today = DateTime.now().toIso8601String().split('T')[0];
    final key = 'processing_count_$today';
    final currentCount = getSetting<int>(key, defaultValue: 0) ?? 0;
    await saveSetting(key, currentCount + 1);
  }

  int getTodayProcessingCount() {
    final today = DateTime.now().toIso8601String().split('T')[0];
    final key = 'processing_count_$today';
    return getSetting<int>(key, defaultValue: 0) ?? 0;
  }

  bool canProcessMore() {
    final isPremium = getSubscriptionStatus();
    if (isPremium) return true;

    final count = getTodayProcessingCount();
    return count < AppConstants.freeProcessingLimit;
  }

  /// Close all boxes
  Future<void> close() async {
    await _settingsBox.close();
    await _imagesBox.close();
    await _cacheBox.close();
  }
}
