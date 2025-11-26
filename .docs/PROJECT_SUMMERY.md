# 🚀 Complete Step-by-Step Commands for AI-Assisted Development

I'll give you **copy-paste ready prompts** to use with AI to build this app from scratch.

---

## 📋 **STEP 1: Project Setup & Structure**

Copy this into AI:

```
Create a new Flutter project for an AI photo editing app called "Scanora".

Requirements:
- Use Flutter 3.24+ with Dart 3.5+
- Modern clean architecture (feature-first folder structure)
- State management: Riverpod 2.0
- Routing: go_router
- Local storage: Hive
- Image processing: image package
- HTTP: dio
- Design: Modern minimalist UI with glassmorphism

Generate the complete folder structure with these features:
/lib
  /core
    /theme (colors, text styles, app theme)
    /constants
    /utils
    /widgets (reusable UI components)
  /features
    /home
    /background_remover
    /photo_enhancer
    /id_photo_maker
    /object_remover
    /upscaler
    /subscription
  /services
    /ai_service
    /ad_service
    /payment_service
    /storage_service
  /models
  /providers

Create pubspec.yaml with all necessary dependencies including:
- riverpod, flutter_riverpod
- go_router
- hive, hive_flutter
- image, image_picker
- dio
- google_mobile_ads
- in_app_purchase
- flutter_svg
- cached_network_image
- shimmer
- lottie

Also create a professional README.md explaining the project structure.
```

---

## 📋 **STEP 2: Design System & Theme**

```
Create a modern minimalist design system for the Scanora app.

Create these files:

1. lib/core/theme/app_colors.dart
- Primary gradient: Purple to Blue (#8B5CF6 to #3B82F6)
- Background: Dark mode (#0F172A, #1E293B) and Light mode (#FFFFFF, #F8FAFC)
- Accent colors for success, error, warning
- Glassmorphism colors with opacity

2. lib/core/theme/app_text_styles.dart
- Use Inter or SF Pro font family
- Heading styles (H1-H6)
- Body text styles
- Button text styles
- Modern font weights (400, 500, 600, 700)

3. lib/core/theme/app_theme.dart
- Complete ThemeData for light and dark mode
- Modern card designs with subtle shadows
- Glassmorphism button styles
- Bottom navigation bar theme
- AppBar theme (transparent with blur)

4. lib/core/widgets/glassmorphic_container.dart
- Reusable glassmorphic container widget
- Blur effect with BackdropFilter
- Gradient borders
- Customizable opacity

Make everything look like a premium modern app (similar to Stripe, Linear, or Vercel design).
```

---

## 📋 **STEP 3: Core Reusable Widgets**

```
Create these reusable UI widgets in lib/core/widgets/:

1. custom_button.dart
- Primary button with gradient
- Secondary button (outlined)
- Icon button
- Loading state with shimmer
- Haptic feedback on press

2. feature_card.dart
- Card for each AI feature on home screen
- Gradient background
- Icon with glow effect
- Title and description
- Tap animation

3. image_preview_card.dart
- Before/After image preview
- Zoom and pan gestures
- Download button
- Share button
- Loading skeleton

4. premium_badge.dart
- "PRO" badge for premium features
- Animated gradient
- Pulsing glow effect

5. bottom_nav_bar.dart
- Modern bottom navigation
- Icon animations on select
- Glassmorphic background

6. loading_overlay.dart
- Full screen loading with AI-themed animation
- Progress indicator
- Cancellable

Make all widgets highly reusable with proper parameters and documentation.
```

---

## 📋 **STEP 4: Home Screen UI**

```
Create the Home Screen for Scanora app.

File: lib/features/home/presentation/home_screen.dart

Requirements:
- Modern glassmorphic AppBar with:
  - App logo/title
  - Settings icon
  - Premium badge (if not subscribed)

- Hero section:
  - Welcome message with user's name (if available)
  - Quick stats (images processed, credits remaining)
  - Beautiful gradient background

- Feature Grid (2 columns):
  Each card should have:
  1. Background Remover (icon: scissors)
  2. Photo Enhancer (icon: sparkles)
  3. ID Photo Maker (icon: id-card)
  4. Object Remover (icon: eraser)
  5. Image Upscaler (icon: expand)
  6. Color Correction (icon: palette)

  Each card:
  - Gradient background
  - Icon with glow effect
  - Feature name
  - "PRO" badge if premium feature
  - Tap animation

- Bottom section:
  - Recent edits carousel
  - Ad banner placeholder

- Floating Action Button:
  - Upload image
  - Camera capture

Use animations: Hero animations, staggered list animations, fade-ins.
Include proper spacing, padding using your design system.
Make it look STUNNING - like a $50 app.
```

---

## 📋 **STEP 5: Background Remover Feature**

```
Create the Background Remover feature with full UI and logic.

Files to create:

1. lib/features/background_remover/presentation/bg_remover_screen.dart

UI Requirements:
- Image picker (gallery + camera)
- Large image preview area
- Processing progress indicator
- Before/After slider comparison
- Bottom action bar:
  - "Remove Background" button
  - "Download" button
  - "Share" button
  - Quality selector (SD free / HD premium)

2. lib/features/background_remover/presentation/widgets/before_after_slider.dart
- Draggable slider to compare before/after
- Smooth animations
- Labels

3. lib/features/background_remover/providers/bg_remover_provider.dart
- State management with Riverpod
- Image loading state
- Processing state
- Result state
- Error handling

4. lib/services/ai_service/background_removal_service.dart
- Placeholder for AI API integration
- Mock processing for now (simulate 2-3 seconds delay)
- Return demo processed image

Add beautiful loading animations, success celebrations, and error states.
Use your glassmorphic design system throughout.
```

---

## 📋 **STEP 6: Photo Enhancer Feature**

```
Create the Photo Enhancer feature.

File: lib/features/photo_enhancer/presentation/enhancer_screen.dart

UI Requirements:
- Image picker
- Enhancement options:
  - Auto Enhance (one-tap)
  - Face Enhancement
  - Sharpen
  - Denoise
  - Brightness/Contrast sliders

- Live preview (if possible, else show processed result)
- Before/After comparison
- Intensity slider (0-100%)
- Download in HD (premium feature)

Provider: lib/features/photo_enhancer/providers/enhancer_provider.dart
- Handle multiple enhancement modes
- Store settings
- Process image

Service: lib/services/ai_service/enhancement_service.dart
- Mock enhancement logic for now
- Apply basic filters using image package
- Simulate AI processing

Make the UI intuitive with clear icons and labels.
Add tooltips for each enhancement option.
```

---

## 📋 **STEP 7: ID Photo Maker**

```
Create ID Photo Maker feature for passport photos, visa photos, etc.

File: lib/features/id_photo_maker/presentation/id_photo_screen.dart

Features:
- Country/Document type selector:
  - US Passport
  - Visa Photo
  - ID Card
  - LinkedIn Profile
  - Custom size

- Auto face detection and centering
- Grid overlay showing photo requirements
- Background color options:
  - White (default)
  - Blue
  - Red
  - Custom

- Photo guidelines panel:
  - Face size percentage
  - Head position
  - Shoulder visibility
  - Validation checks

- Preview with print layout:
  - 4x6 inch layout
  - Multiple copies on one sheet

- Export options:
  - Digital (JPG)
  - Print-ready (PDF)
  - High resolution (premium)

Provider: lib/features/id_photo_maker/providers/id_photo_provider.dart
Service: lib/services/ai_service/id_photo_service.dart

Include country-specific photo size presets (US, UK, India, etc.)
```

---

## 📋 **STEP 8: Monetization Integration**

```
Set up monetization with AdMob and In-App Purchases.

1. lib/services/ad_service/ad_service.dart
- Initialize Google Mobile Ads
- Banner ad widget
- Interstitial ad (show after processing)
- Rewarded ad (for free credits)
- Proper ad lifecycle management

2. lib/services/payment_service/payment_service.dart
- In-app purchase setup
- Subscription tiers:
  - Free (with ads, limited exports)
  - Pro Monthly ($4.99)
  - Pro Yearly ($39.99)
- Purchase flow
- Restore purchases
- Subscription status check

3. lib/features/subscription/presentation/subscription_screen.dart
- Beautiful pricing cards
- Feature comparison table
- "Start Free Trial" button
- Payment processing UI
- Success/failure states

4. Create a credits system:
- lib/services/storage_service/credits_service.dart
- Free users: 10 credits/day
- Watch ad = 5 credits
- Pro users: unlimited

Add proper error handling and loading states for all payment flows.
```

---

## 📋 **STEP 9: Settings & Profile**

```
Create Settings and Profile screens.

File: lib/features/settings/presentation/settings_screen.dart

Sections:
1. Profile:
   - Avatar (editable)
   - Name
   - Email
   - Subscription status

2. Preferences:
   - Theme (Light/Dark/Auto)
   - Default quality
   - Auto-save to gallery
   - Haptic feedback

3. Storage:
   - Clear cache
   - Manage downloads
   - Storage used

4. Subscription:
   - Current plan
   - Manage subscription
   - Restore purchases

5. About:
   - App version
   - Privacy policy
   - Terms of service
   - Rate app
   - Share app
   - Contact support

Use modern list tiles with icons and proper spacing.
Add smooth transitions between screens.
```

---

## 📋 **STEP 10: Onboarding & Splash**

```
Create beautiful onboarding and splash screens.

1. lib/features/onboarding/presentation/splash_screen.dart
- Animated logo
- Gradient background
- Version number
- Check subscription status
- Navigate to onboarding or home

2. lib/features/onboarding/presentation/onboarding_screen.dart
- 3 screens:

  Screen 1: "Remove Backgrounds Instantly"
  - Illustration/animation
  - Description

  Screen 2: "Enhance Your Photos with AI"
  - Illustration/animation
  - Description

  Screen 3: "Professional Results, Every Time"
  - Illustration/animation
  - Description

- Page indicators
- "Skip" button
- "Next" button
- "Get Started" on last screen

Use Lottie animations for visual appeal.
Store onboarding completion status in Hive.
```

---

## 📋 **STEP 11: Routing & Navigation**

```
Set up complete app navigation with go_router.

File: lib/core/router/app_router.dart

Routes:
- / (splash)
- /onboarding
- /home
- /bg-remover
- /enhancer
- /id-photo
- /object-remover
- /upscaler
- /subscription
- /settings
- /image-preview/:id

Add route guards:
- Check if onboarding is completed
- Check subscription status for premium routes
- Redirect logic

Include smooth page transitions and Hero animations.
```

---

## 📋 **STEP 12: Local Storage Setup**

```
Set up Hive for local data storage.

Files:

1. lib/services/storage_service/storage_service.dart
- Initialize Hive
- Create boxes for:
  - User preferences
  - Credits
  - Processed images metadata
  - Subscription info
  - Onboarding status

2. lib/models/processed_image.dart
- Model for storing image metadata
- HiveType annotation
- Fields: id, originalPath, processedPath, timestamp, feature used, etc.

3. lib/models/user_preferences.dart
- Theme preference
- Language
- Quality settings
- Hive adapter

Generate Hive adapters properly.
Add proper error handling for storage operations.
```

---

## 📋 **STEP 13: Image Processing Logic**

```
Implement actual image processing using the image package.

File: lib/services/image_processing/image_processor.dart

Create these methods:

1. cropImage() - crop and resize
2. enhanceImage() - adjust brightness, contrast, saturation
3. removeNoise() - basic denoising
4. sharpenImage() - sharpening filter
5. convertToFormat() - convert between formats
6. compressImage() - reduce file size
7. applyFilter() - color filters

For now, implement basic versions. Later we'll integrate actual AI APIs.

Add progress callbacks for long operations.
Use isolates for heavy processing to avoid UI blocking.
```

---

## 📋 **STEP 14: Polish & Performance**

```
Add final polish to the app:

1. Add loading skeletons using shimmer package
2. Add empty states for:
   - No images processed yet
   - No internet connection
   - API errors

3. Add error handling:
   - Try-catch blocks everywhere
   - User-friendly error messages
   - Retry buttons

4. Add analytics events (prepare for Firebase Analytics):
   - Feature usage
   - Button clicks
   - Subscription events
   - Errors

5. Optimize images:
   - Use cached_network_image
   - Compress uploaded images
   - Lazy load image lists

6. Add haptic feedback on interactions

7. Add success animations after processing

8. Implement proper back button handling

Make sure the app feels smooth and responsive everywhere.
```

---

## 📋 **STEP 15: Testing & Preparation**

```
Prepare app for testing and deployment:

1. Create lib/core/constants/app_constants.dart
- App name, version
- API endpoints (placeholders)
- AdMob IDs (test IDs for now)
- In-app purchase IDs
- Feature limits

2. Add proper error logging
3. Test all features manually
4. Create screenshots for app stores
5. Write app description

Generate a launch checklist:
- [ ] All features working
- [ ] Ads integrated
- [ ] IAP working
- [ ] All screens responsive
- [ ] Dark mode works
- [ ] Proper error handling
- [ ] Privacy policy added
- [ ] Terms of service added
```

---

## 🎯 **HOW TO USE THESE PROMPTS**

### Copy each step into AI in order:

1. **Start with Step 1** - Let AI generate the project structure
2. **Move to Step 2** - Design system
3. **Continue sequentially** through all 15 steps
4. After each step, **review the generated code**
5. Ask follow-up questions if needed like:
   - "Make this button more modern"
   - "Add animation to this transition"
   - "Fix any errors in this code"

---

## 💡 **BONUS PROMPTS** (Use as needed)

**For UI improvements:**

```
Make this screen more premium looking. Add glassmorphism, better shadows, smooth animations, and modern spacing. Reference apps like Stripe, Linear, or Apple's design language.
```

**For bug fixes:**

```
This feature isn't working: [describe issue]. Debug and fix it with proper error handling.
```

**For optimization:**

```
Optimize this code for better performance. Use best practices for Flutter and ensure smooth 60fps animations.
```

---

## ⚡ **Next Steps After Development**

Once AI builds everything:

1. **Test thoroughly** on Android & iOS
2. **Integrate real AI APIs**:
   - Remove.bg API (background removal)
   - DeepAI (enhancement)
   - Or build your own with TensorFlow Lite
3. **Set up Firebase** (Analytics, Crashlytics)
4. **Configure real AdMob & IAP IDs**
5. **Deploy to Play Store & App Store**

---

**Ready to start?**

Copy **Step 1** into AI now and let me know if you need any clarification! 🚀
