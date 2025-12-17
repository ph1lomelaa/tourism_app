# Kazakhstan Tourism Booking App 🇰🇿

A cross-platform mobile application built with Flutter for discovering and booking tours to Kazakhstan's most beautiful attractions.

## 📱 About The Project

This mobile application was developed as my Capstone Project for the Mobile Application Development course. The goal was to create a practical solution that helps tourists explore Kazakhstan's cultural and natural treasures while providing a seamless booking experience.

### Why This Project?

Kazakhstan has incredible tourist destinations, but many international visitors struggle to find reliable information and booking services. This app aims to solve that problem by providing:
- Detailed information about top Kazakhstan attractions
- Easy booking system with real-time availability
- Cultural tips and travel recommendations
- Multi-language support for international tourists

## Key Features

### User Authentication
- Email/password registration and login
- Secure authentication using Firebase Auth
- Password reset functionality
- User profile management

### Attractions Discovery
- Browse 12+ carefully curated Kazakhstan attractions
- High-quality photos and detailed descriptions
- Filter by category (Nature, Historical, Sports, etc.)
- Search functionality by name or location
- Cultural tips and best visiting times

### Booking System
- Select date, time, and number of guests
- Real-time price calculation
- Booking confirmation with QR code
- View all your bookings in one place
- Booking history and status tracking

### User Experience
- Beautiful onboarding screens
- Smooth animations and transitions
- Responsive design for different screen sizes
- Offline data caching
- Fast loading times

##  Technology Stack

### Frontend
- **Flutter 3.35.6** - Cross-platform UI framework
- **Dart** - Programming language
- **Provider** - State management solution
- **Google Fonts** - Beautiful typography

### Backend & Database
- Firebase Authentication** - User management
- Cloud Firestore** - NoSQL database for real-time data
- Firebase Storage** - Image and media storage
- http
- dio
- firebase_core


### Additional Libraries
```yaml
dependencies:
  flutter:
    sdk: flutter
  
  # UI Components
  cupertino_icons: ^1.0.8
  google_fonts: ^6.2.1
  cached_network_image: ^3.3.1
  
  # State Management
  provider: ^6.1.2
  
  # Firebase
  firebase_core: ^3.6.0
  firebase_auth: ^5.3.1
  cloud_firestore: ^5.4.4
  
  # Utilities
  intl: ^0.19.0
  uuid: ^4.5.1
  qr_flutter: ^4.1.0
```

##  Project Structure

```
lib/
├── main.dart                 # Application entry point
├── models/                   # Data models
│   ├── user.dart
│   ├── attraction.dart
│   └── booking.dart
├── providers/                # State management
│   ├── auth_provider.dart
│   ├── attraction_provider.dart
│   └── booking_provider.dart
├── services/                 # Business logic
│   ├── auth_service.dart
│   ├── attraction_service.dart
│   └── booking_service.dart
├── screens/                  # UI screens
│   ├── onboarding_screen.dart
│   ├── login_screen.dart
│   ├── signup_screen.dart
│   ├── home_screen.dart
│   ├── attraction_detail_screen.dart
│   ├── booking_summary_screen.dart
│   ├── booking_confirmation_screen.dart
│   ├── my_bookings_screen.dart
│   ├── profile_screen.dart
│   └── search_results_screen.dart
└── widgets/                  # Reusable components
    ├── attraction_card.dart
    ├── booking_card.dart
    └── custom_button.dart
```

## 🏗️ Architecture

The app follows **Clean Architecture** principles with clear separation of concerns:

### Layers:

1. **Presentation Layer** (Screens & Widgets)
   - User interface components
   - Displays data from providers
   - Handles user interactions

2. **Business Logic Layer** (Providers)
   - State management using Provider pattern
   - Connects UI with services
   - Manages app state and data flow

3. **Data Layer** (Services & Models)
   - Firebase integration
   - Data models and entities
   - API calls and database operations

### State Management: Provider Pattern

I chose Provider because:
- Simple to understand and implement
- Officially recommended by Flutter team
- Perfect for medium-sized apps
- Good performance with ChangeNotifier
- Easy testing and debugging

## 🔥 Firebase Configuration

### Firestore Database Structure

```
users/
  {userId}/
    - email: string
    - name: string
    - createdAt: timestamp
    - lastLoginAt: timestamp

attractions/
  {attractionId}/
    - name: string
    - location: string
    - description: string
    - price: number
    - rating: number
    - reviews: number
    - image: string
    - category: string
    - duration: string
    - maxGuests: number
    - availableTimes: array
    - culturalTips: array

bookings/
  {bookingId}/
    - userId: string
    - attractionId: string
    - attractionName: string
    - attractionImage: string
    - date: string
    - time: string
    - guests: number
    - totalPrice: number
    - status: string
    - createdAt: timestamp
```

### Security Rules

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    
    // Users can only read/write their own data
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
    
    // Everyone can read attractions
    match /attractions/{attractionId} {
      allow read: if true;
      allow write: if false; // Admin only
    }
    
    // Users can manage their own bookings
    match /bookings/{bookingId} {
      allow read: if request.auth != null && 
                     request.auth.uid == resource.data.userId;
      allow create: if request.auth != null && 
                       request.auth.uid == request.resource.data.userId;
      allow update, delete: if request.auth != null && 
                              request.auth.uid == resource.data.userId;
    }
  }
}
```
### Prerequisites

Before running this project, make sure you have:

- Flutter SDK (3.0.0 or higher)
- Dart SDK (2.17.0 or higher)
- Android Studio / Xcode for running emulators
- Firebase account
- Git for version control

### Installation Steps

1. **Clone the repository**
```bash
git clone https://github.com/yourusername/kazakhstan-tourism-app.git
cd kazakhstan-tourism-app
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Firebase Setup**

   a. Create a new Firebase project at https://console.firebase.google.com/
   
   b. Add iOS and Android apps to your Firebase project
   
   c. Download configuration files:
      - `google-services.json` → place in `android/app/`
      - `GoogleService-Info.plist` → place in `ios/Runner/`
   
   d. Install FlutterFire CLI:
   ```bash
   dart pub global activate flutterfire_cli
   ```
   
   e. Configure Firebase:
   ```bash
   flutterfire configure
   ```

4. **Enable Firebase Services**
   - Go to Firebase Console
   - Enable **Authentication** (Email/Password)
   - Enable **Cloud Firestore** (Start in test mode)
   - Set up Firestore security rules (see above)

5. **Add Sample Data**
   
   Go to Firestore Console → Data → Create collection `attractions`
   
   Add sample attractions manually or use the provided seed script

6. **Run the app**
```bash
# Run on iOS simulator
flutter run -d ios

# Run on Android emulator
flutter run -d android

# Run on physical device
flutter run
```

## Supported Platforms

-  iOS (13.0+)
-  Android (API 21+)
-  macOS (for development/testing)
-  Web (experimental)

### Run Tests
```bash
# Run all tests
flutter test

# Run tests with coverage
flutter test --coverage
```

### Manual Testing Checklist

- [ ] User can register with email/password
- [ ] User can login with existing credentials
- [ ] User can reset password
- [ ] Attractions load correctly from Firestore
- [ ] Search functionality works
- [ ] Filter by category works
- [ ] User can view attraction details
- [ ] User can create a booking
- [ ] Booking confirmation shows QR code
- [ ] User can view all their bookings
- [ ] User can update their profile
- [ ] User can logout



### UI/UX Principles Applied
- **Material Design 3** for Android
- **Human Interface Guidelines** for iOS
- Consistent spacing and padding (8px grid system)
- Clear visual hierarchy
- Accessible color contrasts
- Intuitive navigation patterns

## Known Issues & Future Improvements

### Current Limitations
- No offline mode for bookings (only attractions cached)
- Payment integration not implemented (planned for v2)
- Limited to 12 attractions (easy to expand)
- No push notifications yet

### Planned Features (v2.0)
- [ ] Payment gateway integration (Stripe/PayPal)
- [ ] Multi-language support (English, Russian, Kazakh)
- [ ] Google Maps integration for directions
- [ ] Social login (Google, Facebook)
- [ ] Reviews and ratings system
- [ ] Favorites/Wishlist functionality
- [ ] Push notifications for booking reminders
- [ ] Dark mode support
- [ ] Advanced filters (price range, duration, distance)
- [ ] Tour guide booking
- [ ] Group bookings


### Challenges Overcome
1. **Firebase Setup Issues** - Took time to understand FlutterFire CLI
2. **State Management** - Learned when to use different providers
3. **Image Loading** - Implemented caching for better performance
4. **Responsive Design** - Made UI work on different screen sizes
5. **Xcode Build Issues** - Resolved pod install problems on macOS

##  License

This project was created for educational purposes as part of my Capstone Project. Feel free to use it as a reference for your own learning.


## 📞 Contact

**Muslima** - 230103269@sdu.edu.kz

Project Link: https://github.com/yourusername/kazakhstan-tourism-app

