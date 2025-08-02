# Financial Education Flutter App

A comprehensive Flutter application for financial education with BLoC pattern, theme management, and modern architecture.

## 🚀 Features

- **BLoC Pattern**: State management using flutter_bloc
- **Theme Management**: Light and dark theme support with persistence
- **Navigation**: GoRouter for type-safe navigation
- **Modern UI**: Material Design 3 with custom components
- **Financial Education**: Lessons, quizzes, and progress tracking
- **Responsive Design**: Works on all screen sizes

## 📁 Project Structure

```
lib/
├── core/
│   ├── bloc/
│   │   └── theme_bloc.dart          # Theme state management
│   ├── router/
│   │   └── app_router.dart          # Navigation configuration
│   ├── theme/
│   │   └── app_theme.dart           # Light and dark themes
│   └── utils/
│       ├── constants.dart            # App constants
│       └── helpers.dart             # Utility functions
├── features/
│   ├── home/
│   │   └── presentation/
│   │       └── pages/
│   │           └── home_page.dart   # Home screen
│   └── settings/
│       └── presentation/
│           └── pages/
│               └── settings_page.dart # Settings screen
├── shared/
│   ├── models/
│   │   ├── user_model.dart          # User data model
│   │   └── lesson_model.dart        # Lesson data model
│   └── widgets/
│       ├── custom_button.dart       # Reusable button component
│       └── custom_card.dart         # Reusable card component
└── main.dart                        # App entry point
```

## 🎨 Theme System

The app supports both light and dark themes with automatic persistence:

- **Light Theme**: Clean, bright interface with blue accent colors
- **Dark Theme**: Easy on the eyes with proper contrast
- **Financial Colors**: Special color palette for financial education
- **Persistence**: Theme preference is saved and restored

## 🔧 State Management

Using BLoC pattern for predictable state management:

- **ThemeBloc**: Manages theme state and persistence
- **Events**: ThemeChanged, ThemeLoaded
- **States**: ThemeInitial, ThemeLoadedState

## 🧭 Navigation

GoRouter provides type-safe navigation with the following routes:

- `/` - Home page
- `/login` - Login screen
- `/register` - Registration screen
- `/dashboard` - Main dashboard
- `/profile` - User profile
- `/settings` - App settings
- `/lessons` - Lesson library
- `/quiz` - Quiz interface
- `/progress` - Progress tracking

## 📦 Dependencies

```yaml
dependencies:
  flutter_bloc: ^8.1.6
  bloc: ^8.1.3
  equatable: ^2.0.5
  shared_preferences: ^2.2.3
  go_router: ^14.2.7
  flutter_secure_storage: ^9.2.2
  intl: ^0.19.0
```

## 🚀 Getting Started

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd financial_education_flutter
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

## 🎯 Key Features Implemented

### Theme Management
- ✅ Light and dark theme support
- ✅ Theme persistence using SharedPreferences
- ✅ BLoC pattern for theme state management
- ✅ Automatic theme switching

### Navigation
- ✅ GoRouter configuration
- ✅ Type-safe navigation
- ✅ Route definitions for all screens

### UI Components
- ✅ Custom button component with multiple styles
- ✅ Custom card component with headers
- ✅ Responsive design
- ✅ Material Design 3 compliance

### Data Models
- ✅ User model with experience points and achievements
- ✅ Lesson model with progress tracking
- ✅ Equatable for value equality

### Utilities
- ✅ Currency and percentage formatting
- ✅ Date and time helpers
- ✅ Validation functions
- ✅ UI helper functions

## 🎨 Custom Components

### CustomButton
A versatile button component with multiple styles:
- Primary, secondary, outline, and text variants
- Loading state support
- Icon support
- Customizable size

### CustomCard
A flexible card component:
- Standard card with customizable styling
- Card with header for organized content
- Clickable variants
- Theme-aware colors

## 🔮 Future Enhancements

- [ ] Authentication system
- [ ] Lesson content management
- [ ] Quiz system implementation
- [ ] Progress tracking
- [ ] Offline support
- [ ] Push notifications
- [ ] Analytics integration
- [ ] Multi-language support

## 📱 Screenshots

*Screenshots will be added once the design is implemented*

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## 📄 License

This project is licensed under the MIT License.

## 🆘 Support

For support, please open an issue in the repository or contact the development team.

---

**Note**: This is a foundation project ready for implementing the actual financial education content and features. The architecture is set up to scale with additional features and maintain clean, testable code.
# FinArena
# FinArena
