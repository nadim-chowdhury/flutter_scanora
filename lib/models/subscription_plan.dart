class SubscriptionPlan {
  final String id;
  final String name;
  final String description;
  final double price;
  final String currency;
  final String duration; // 'monthly' or 'yearly'
  final List<String> features;
  final bool isPopular;
  final String? discountPercentage;

  const SubscriptionPlan({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    this.currency = 'USD',
    required this.duration,
    required this.features,
    this.isPopular = false,
    this.discountPercentage,
  });

  factory SubscriptionPlan.fromJson(Map<String, dynamic> json) {
    return SubscriptionPlan(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      price: (json['price'] as num).toDouble(),
      currency: json['currency'] as String? ?? 'USD',
      duration: json['duration'] as String,
      features: (json['features'] as List<dynamic>).cast<String>(),
      isPopular: json['isPopular'] as bool? ?? false,
      discountPercentage: json['discountPercentage'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'currency': currency,
      'duration': duration,
      'features': features,
      'isPopular': isPopular,
      'discountPercentage': discountPercentage,
    };
  }

  // Predefined plans
  static const SubscriptionPlan free = SubscriptionPlan(
    id: 'free',
    name: 'Free',
    description: 'Basic features for casual users',
    price: 0,
    duration: 'forever',
    features: [
      '5 images per day',
      'Basic photo enhancement',
      'Standard quality',
      'Ads supported',
    ],
  );

  static const SubscriptionPlan monthly = SubscriptionPlan(
    id: 'scanora_monthly',
    name: 'Pro Monthly',
    description: 'Full access to all features',
    price: 9.99,
    duration: 'monthly',
    features: [
      'Unlimited processing',
      'All AI features',
      'HD quality exports',
      'No ads',
      'Priority support',
      'Cloud storage',
    ],
  );

  static const SubscriptionPlan yearly = SubscriptionPlan(
    id: 'scanora_yearly',
    name: 'Pro Yearly',
    description: 'Best value - Save 40%',
    price: 59.99,
    duration: 'yearly',
    features: [
      'Unlimited processing',
      'All AI features',
      'HD quality exports',
      'No ads',
      'Priority support',
      'Cloud storage',
      'Early access to new features',
    ],
    isPopular: true,
    discountPercentage: '40%',
  );

  static List<SubscriptionPlan> get allPlans => [free, monthly, yearly];
}
