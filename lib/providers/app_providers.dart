import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/ai_service/ai_service.dart';
import '../services/ad_service/ad_service.dart';
import '../services/payment_service/payment_service.dart';
import '../services/storage_service/storage_service.dart';

/// Global providers for services

// Storage Service Provider
final storageServiceProvider = Provider<StorageService>((ref) {
  return StorageService();
});

// AI Service Provider
final aiServiceProvider = Provider<AIService>((ref) {
  return AIService();
});

// Ad Service Provider
final adServiceProvider = Provider<AdService>((ref) {
  return AdService();
});

// Payment Service Provider
final paymentServiceProvider = Provider<PaymentService>((ref) {
  return PaymentService();
});

// Theme Mode Provider
final themeModeProvider = StateNotifierProvider<ThemeModeNotifier, String>((ref) {
  final storage = ref.watch(storageServiceProvider);
  return ThemeModeNotifier(storage);
});

class ThemeModeNotifier extends StateNotifier<String> {
  final StorageService _storage;

  ThemeModeNotifier(this._storage) : super('system') {
    _loadThemeMode();
  }

  void _loadThemeMode() {
    state = _storage.getThemeMode();
  }

  Future<void> setThemeMode(String mode) async {
    await _storage.saveThemeMode(mode);
    state = mode;
  }
}

// Subscription Status Provider
final subscriptionStatusProvider =
    StateNotifierProvider<SubscriptionStatusNotifier, bool>((ref) {
  final storage = ref.watch(storageServiceProvider);
  return SubscriptionStatusNotifier(storage);
});

class SubscriptionStatusNotifier extends StateNotifier<bool> {
  final StorageService _storage;

  SubscriptionStatusNotifier(this._storage) : super(false) {
    _loadSubscriptionStatus();
  }

  void _loadSubscriptionStatus() {
    state = _storage.getSubscriptionStatus();
  }

  Future<void> updateSubscriptionStatus(bool isPremium) async {
    await _storage.saveSubscriptionStatus(isPremium);
    state = isPremium;
  }
}

// Processing Count Provider
final processingCountProvider = StateNotifierProvider<ProcessingCountNotifier, int>((ref) {
  final storage = ref.watch(storageServiceProvider);
  return ProcessingCountNotifier(storage);
});

class ProcessingCountNotifier extends StateNotifier<int> {
  final StorageService _storage;

  ProcessingCountNotifier(this._storage) : super(0) {
    _loadProcessingCount();
  }

  void _loadProcessingCount() {
    state = _storage.getTodayProcessingCount();
  }

  Future<void> incrementCount() async {
    await _storage.incrementProcessingCount();
    state = _storage.getTodayProcessingCount();
  }

  bool canProcessMore() {
    return _storage.canProcessMore();
  }
}
