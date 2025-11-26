# 🎨 Scanora - AI-Powered Photo Editing App

<div align="center">

![Flutter](https://img.shields.io/badge/Flutter-3.24+-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.5+-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)

**Transform your photos with advanced AI technology**

[Features](#features) • [Architecture](#architecture) • [Getting Started](#getting-started) • [Project Structure](#project-structure)

</div>

---

## 📱 About

Scanora is a modern, AI-powered photo editing application built with Flutter. It provides professional-grade image processing capabilities with an intuitive, glassmorphism-inspired user interface.

## ✨ Features

### 🎯 Core Features

- **Background Remover** - Remove backgrounds from images with AI precision
- **Photo Enhancer** - Enhance photo quality with intelligent algorithms
- **ID Photo Maker** - Create professional ID photos with custom dimensions
- **Object Remover** - Remove unwanted objects from your photos
- **Image Upscaler** - Upscale images up to 4x without quality loss
- **Premium Subscription** - Unlock unlimited processing and advanced features

### 🎨 Design Features

- Modern glassmorphism UI design
- Dark and light theme support
- Smooth animations and transitions
- Responsive layouts for all screen sizes
- Material 3 design system

### 💎 Premium Features

- Unlimited image processing
- HD quality exports
- Ad-free experience
- Priority support
- Cloud storage integration

## 🏗️ Architecture

Scanora follows **Clean Architecture** principles with a **feature-first** folder structure:

### Architecture Layers

```
┌─────────────────────────────────────┐
│        Presentation Layer           │
│   (Pages, Widgets, Providers)       │
├─────────────────────────────────────┤
│         Domain Layer                │
│      (Models, Use Cases)            │
├─────────────────────────────────────┤
│          Data Layer                 │
│  (Repositories, Data Sources)       │
├─────────────────────────────────────┤
│         Services Layer              │
│   (AI, Storage, Ads, Payment)       │
└─────────────────────────────────────┘
```

### Technology Stack

| Category             | Technology                         |
| -------------------- | ---------------------------------- |
| **Framework**        | Flutter 3.24+                      |
| **Language**         | Dart 3.5+                          |
| **State Management** | Riverpod 2.0                       |
| **Routing**          | go_router                          |
| **Local Storage**    | Hive                               |
| **HTTP Client**      | Dio                                |
| **Image Processing** | image package                      |
| **Monetization**     | Google Mobile Ads, In-App Purchase |
| **UI Components**    | flutter_svg, lottie, shimmer       |

## 📂 Project Structure

```
lib/
├── core/                           # Core functionality
│   ├── theme/                      # Theme configuration
│   │   ├── app_colors.dart        # Color palette
│   │   ├── app_text_styles.dart   # Typography
│   │   └── app_theme.dart         # Theme data
│   ├── constants/                  # App constants
│   │   └── app_constants.dart
│   ├── utils/                      # Utility functions
│   │   └── image_utils.dart       # Image processing utilities
│   └── widgets/                    # Reusable widgets
│       ├── glass_container.dart   # Glassmorphism container
│       └── custom_button.dart     # Custom button widget
│
├── features/                       # Feature modules
│   ├── home/                       # Home feature
│   │   └── presentation/
│   │       ├── pages/
│   │       │   └── home_page.dart
│   │       └── widgets/
│   │           └── feature_card.dart
│   ├── background_remover/         # Background removal
│   │   └── presentation/
│   │       └── pages/
│   ├── photo_enhancer/             # Photo enhancement
│   │   └── presentation/
│   │       └── pages/
│   ├── id_photo_maker/             # ID photo creation
│   │   └── presentation/
│   │       └── pages/
│   ├── object_remover/             # Object removal
│   │   └── presentation/
│   │       └── pages/
│   ├── upscaler/                   # Image upscaling
│   │   └── presentation/
│   │       └── pages/
│   └── subscription/               # Subscription management
│       └── presentation/
│           └── pages/
│
├── services/                       # Service layer
│   ├── ai_service/                 # AI processing service
│   │   └── ai_service.dart
│   ├── ad_service/                 # Advertisement service
│   │   └── ad_service.dart
│   ├── payment_service/            # Payment processing
│   │   └── payment_service.dart
│   └── storage_service/            # Local storage
│       └── storage_service.dart
│
├── models/                         # Data models
│   ├── processed_image.dart       # Processed image model
│   └── subscription_plan.dart     # Subscription plan model
│
├── providers/                      # Riverpod providers
│   └── app_providers.dart         # Global providers
│
└── main.dart                       # App entry point
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK 3.24 or higher
- Dart SDK 3.5 or higher
- Android Studio / VS Code
- Git

### Installation

1. **Clone the repository**

   ```bash
   git clone https://github.com/yourusername/flutter_scanora.git
   cd flutter_scanora
   ```

2. **Install dependencies**

   ```bash
   flutter pub get
   ```

3. **Run code generation**

   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

### Configuration

#### API Configuration

Update the API base URL in `lib/core/constants/app_constants.dart`:

```dart
static const String baseUrl = 'https://your-api-url.com';
```

#### Ad Configuration

Replace test ad unit IDs in `lib/core/constants/app_constants.dart` with your production IDs:

```dart
static const String adUnitIdBanner = 'your-banner-ad-id';
static const String adUnitIdInterstitial = 'your-interstitial-ad-id';
static const String adUnitIdRewarded = 'your-rewarded-ad-id';
```

#### In-App Purchase Configuration

Update subscription product IDs in `lib/core/constants/app_constants.dart`:

```dart
static const String monthlyPlanId = 'your_monthly_plan_id';
static const String yearlyPlanId = 'your_yearly_plan_id';
```

## 🎨 Design System

### Color Palette

- **Primary Gradient**: Indigo (#6366F1) → Purple (#8B5CF6)
- **Secondary Gradient**: Cyan (#06B6D4) → Blue (#3B82F6)
- **Accent Gradient**: Pink (#EC4899) → Orange (#F97316)

### Typography

The app uses the **Inter** font family with the following weights:

- Regular (400)
- Medium (500)
- SemiBold (600)
- Bold (700)

### Glassmorphism

The UI features glassmorphism design with:

- Backdrop blur effects
- Semi-transparent backgrounds
- Gradient overlays
- Subtle borders

## 🧪 Testing

Run tests with:

```bash
flutter test
```

## 📦 Building

### Android

```bash
flutter build apk --release
```

### iOS

```bash
flutter build ios --release
```

## 🔧 Development

### Code Generation

When you modify Hive models or Riverpod providers, run:

```bash
flutter pub run build_runner watch
```

### Linting

```bash
flutter analyze
```

### Format Code

```bash
flutter format .
```

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👥 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the project
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📧 Contact

For questions or support, please contact: support@scanora.com

---

<div align="center">

**Made with ❤️ using Flutter**

</div>
