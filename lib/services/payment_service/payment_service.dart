import 'dart:async';
import 'package:in_app_purchase/in_app_purchase.dart';
import '../../core/constants/app_constants.dart';

/// Payment service for in-app purchases
class PaymentService {
  static final PaymentService _instance = PaymentService._internal();
  factory PaymentService() => _instance;
  PaymentService._internal();

  final InAppPurchase _inAppPurchase = InAppPurchase.instance;
  late StreamSubscription<List<PurchaseDetails>> _subscription;

  final Set<String> _productIds = {
    AppConstants.monthlyPlanId,
    AppConstants.yearlyPlanId,
  };

  List<ProductDetails> _products = [];
  bool _isAvailable = false;
  bool _purchasePending = false;

  /// Initialize payment service
  Future<void> initialize({
    required Function(PurchaseDetails) onPurchaseUpdated,
  }) async {
    _isAvailable = await _inAppPurchase.isAvailable();

    if (!_isAvailable) {
      print('In-app purchase not available');
      return;
    }

    // Listen to purchase updates
    _subscription = _inAppPurchase.purchaseStream.listen(
      (purchases) {
        _handlePurchaseUpdates(purchases, onPurchaseUpdated);
      },
      onDone: () => _subscription.cancel(),
      onError: (error) => print('Purchase stream error: $error'),
    );

    // Load products
    await loadProducts();
  }

  /// Load available products
  Future<void> loadProducts() async {
    if (!_isAvailable) return;

    final response = await _inAppPurchase.queryProductDetails(_productIds);

    if (response.error != null) {
      print('Error loading products: ${response.error}');
      return;
    }

    if (response.productDetails.isEmpty) {
      print('No products found');
      return;
    }

    _products = response.productDetails;
  }

  /// Get available products
  List<ProductDetails> get products => _products;

  /// Purchase a product
  Future<bool> purchaseProduct(ProductDetails product) async {
    if (!_isAvailable) {
      print('In-app purchase not available');
      return false;
    }

    _purchasePending = true;

    final purchaseParam = PurchaseParam(productDetails: product);
    
    try {
      final success = await _inAppPurchase.buyNonConsumable(
        purchaseParam: purchaseParam,
      );
      return success;
    } catch (e) {
      print('Purchase error: $e');
      _purchasePending = false;
      return false;
    }
  }

  /// Restore purchases
  Future<void> restorePurchases() async {
    if (!_isAvailable) return;

    try {
      await _inAppPurchase.restorePurchases();
    } catch (e) {
      print('Restore purchases error: $e');
    }
  }

  /// Handle purchase updates
  void _handlePurchaseUpdates(
    List<PurchaseDetails> purchases,
    Function(PurchaseDetails) onPurchaseUpdated,
  ) {
    for (final purchase in purchases) {
      if (purchase.status == PurchaseStatus.pending) {
        _purchasePending = true;
      } else {
        _purchasePending = false;

        if (purchase.status == PurchaseStatus.error) {
          print('Purchase error: ${purchase.error}');
        } else if (purchase.status == PurchaseStatus.purchased ||
            purchase.status == PurchaseStatus.restored) {
          // Verify purchase and grant access
          onPurchaseUpdated(purchase);
        }

        if (purchase.pendingCompletePurchase) {
          _inAppPurchase.completePurchase(purchase);
        }
      }
    }
  }

  /// Check if user has active subscription
  Future<bool> hasActiveSubscription() async {
    if (!_isAvailable) return false;

    try {
      await _inAppPurchase.restorePurchases();
      // Check if any subscription is active
      // This is a simplified version - implement proper verification
      return false;
    } catch (e) {
      print('Error checking subscription: $e');
      return false;
    }
  }

  /// Get product by ID
  ProductDetails? getProductById(String productId) {
    try {
      return _products.firstWhere((product) => product.id == productId);
    } catch (e) {
      return null;
    }
  }

  /// Check if purchase is pending
  bool get isPurchasePending => _purchasePending;

  /// Check if service is available
  bool get isAvailable => _isAvailable;

  /// Dispose
  void dispose() {
    _subscription.cancel();
  }
}
