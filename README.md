
# ⚡ ZenVolt

### AI-Based Electricity Bill Prediction and Energy Management System

![Flutter](https://img.shields.io/badge/Flutter-Framework-02569B?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-Language-0175C2?logo=dart)
![Status](https://img.shields.io/badge/Status-In%20Development-orange)
![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20Web-green)

## 📌 Project Overview

ZenVolt is an AI-based electricity bill prediction and energy management application designed to help households monitor electricity consumption, manage monthly bills, estimate future expenses, and adopt energy-efficient practices.

The application aims to combine machine learning, electricity consumption analysis, and personalized energy-saving recommendations to help users make informed decisions about their energy usage.

ZenVolt is currently under development, with its frontend implemented using Flutter and Dart.

## 🎯 Project Objectives

- Simplify electricity bill management.
- Monitor household electricity consumption.
- Predict upcoming electricity bills using machine learning.
- Help users identify energy-saving opportunities.
- Provide personalized energy management recommendations.
- Encourage sustainable electricity consumption.
- Help households manage their monthly electricity budget.

## ✨ Features

### 1. User Authentication

- Splash screen with ZenVolt branding.
- User login interface.
- Account registration.
- Password visibility control.
- Remember me option.
- Forgot password interface.
- Email and phone number validation for password reset.

### 2. Home Dashboard

- Electricity consumption overview.
- Estimated upcoming electricity bill.
- Previous electricity bill summary.
- Daily and monthly consumption visualization.
- Monthly budget overview.
- Quick access to energy management features.
- Notification interface.

### 3. Electricity Bill Management

- Add electricity bills manually.
- View monthly bill history.
- Edit and delete bill records.
- Search electricity bills.
- Track paid and pending bills.
- View electricity consumption details.
- Select electricity bill PDF files.
- Display selected PDF filename and size.
- Remove or replace selected PDF files.

### 4. AI Bill Prediction and Insights

- Estimated upcoming electricity bill.
- Predicted electricity consumption in kWh.
- Estimated bill amount range.
- Previous and predicted bill comparison.
- Percentage increase calculation.
- Historical electricity bill visualization.
- Forecast trend visualization using CustomPainter.
- Prediction explanation interface.

### 5. AI Energy Assistant

- Estimated potential monthly savings.
- Energy-saving recommendations.
- Appliance usage suggestions.
- Interactive chatbot interface.
- Keyword-based responses.
- Quick question options.
- Automatic chat scrolling.
- Electricity consumption and savings guidance.

### 6. User Profile

- User profile interface.
- Personal information display.
- Account management interface.
- Profile-related settings.

## 🎨 UI/UX Design

ZenVolt follows a clean, modern, and user-friendly design inspired by the Pokémon Ampharos colour palette.

| Colour | Hex Code | Usage |
|--------|----------|-------|
| Golden Yellow | `#F5C842` | Primary buttons and highlights |
| Dark Charcoal | `#292638` | Text and icons |
| Warm Cream | `#F5F2E8` | Application background |
| Lavender | `#B9A0CE` | Charts and secondary elements |
| Coral Red | `#E94B55` | Alerts and warnings |

### Design Highlights

- Custom ZenVolt branding and logo.
- Consistent colour palette across screens.
- Light-themed interface.
- Rounded cards and buttons.
- Responsive Flutter layouts.
- Five-section bottom navigation design.
- Minimal and accessible user interface.

## 🛠️ Technology Stack

### Frontend

| Technology | Purpose |
|------------|---------|
| Flutter | Application development |
| Dart | Programming language |
| Material Design | User interface components |
| CustomPainter | Charts and custom graphics |
| File Picker | PDF file selection |

### Planned Backend

| Technology | Purpose |
|------------|---------|
| Python | Backend and machine learning |
| Flask | REST API development |
| Scikit-learn | Electricity bill prediction |
| Pandas | Data processing |
| NumPy | Numerical operations |
| Linear Regression | Initial prediction model |
| Firebase / MySQL | User and electricity bill storage |

The backend and database technologies are planned and are not yet integrated into the current frontend.

## 📂 Project Structure

```text
ZenVolt/
│
├── lib/
│   ├── screens/
│   │   ├── auth_screens.dart
│   │   ├── register.dart
│   │   ├── reset_password_screen.dart
│   │   ├── home_screen.dart
│   │   ├── bills_screen.dart
│   │   ├── insights_screen.dart
│   │   ├── assistant_screen.dart
│   │   └── profile_screen.dart
│   │
│   ├── theme/
│   │   └── zenvolt_theme.dart
│   │
│   ├── widgets/
│   │   └── zenvolt_logo.dart
│   │
│   └── main.dart
│
├── android/
├── web/
├── pubspec.yaml
├── pubspec.lock
├── .gitignore
└── README.md
```

## 📄 Screen Description

| File | Description |
|------|-------------|
| `main.dart` | Application entry point |
| `auth_screens.dart` | Splash, login, registration and forgot password interfaces |
| `register.dart` | User registration interface |
| `reset_password_screen.dart` | Password reset interface |
| `home_screen.dart` | Main energy management dashboard |
| `bills_screen.dart` | Electricity bill management and PDF selection |
| `insights_screen.dart` | Bill prediction and consumption visualization |
| `assistant_screen.dart` | Energy recommendations and chatbot interface |
| `profile_screen.dart` | User profile and account interface |
| `zenvolt_theme.dart` | Application theme and colour definitions |
| `zenvolt_logo.dart` | Custom ZenVolt logo widget |

## 📸 Application Screenshots

Screenshots of the application will be added as development progresses.

| Screen | Description |
|--------|-------------|
| Splash Screen | ZenVolt branding |
| Login | User authentication interface |
| Register | New account registration |
| Forgot Password | Password recovery interface |
| Home Dashboard | Electricity consumption overview |
| Bills | Electricity bill management |
| Insights | Electricity bill prediction |
| Assistant | Energy-saving recommendations |
| Profile | User account information |

## 🚀 Getting Started

### Prerequisites

Ensure that the following tools are installed:

- Flutter SDK
- Dart SDK
- Visual Studio Code or Android Studio
- Git
- Google Chrome or an Android emulator

### Installation

1. Clone the repository.

```bash
git clone <your-repository-url>
```

2. Navigate to the project directory.

```bash
cd ZenVolt
```

3. Install the required dependencies.

```bash
flutter pub get
```

4. Check the Flutter environment.

```bash
flutter doctor
```

5. Run the application.

```bash
flutter run
```

To run the application in Google Chrome:

```bash
flutter run -d chrome
```

## 📊 Development Progress

### Frontend Development

- [x] Application branding and custom logo
- [x] Application colour palette
- [x] Splash screen
- [x] Login interface
- [x] Registration interface
- [x] Forgot password interface
- [x] Home dashboard
- [x] Electricity bill management
- [x] Historical bill visualization
- [x] AI prediction interface
- [x] Energy assistant interface
- [x] Rule-based chatbot
- [x] User profile interface

## ⚠️ Current Project Status

ZenVolt is currently in the frontend development stage.

The electricity bill amounts, consumption records, prediction results, and energy-saving estimates displayed in the application use demonstration data.

The energy assistant currently uses rule-based responses rather than a connected generative AI model.

PDF file selection is being developed as part of the bill management module. Server-side PDF processing, database storage, secure authentication, and machine learning integration are planned for subsequent development stages.

## 🎓 Academic Information

**Project Title:** AI-Based Electricity Bill Prediction and Energy Management System

**Application Name:** ZenVolt

**Course:** Bachelor of Computer Applications (BCA)

**Institution:** Assumption College Autonomous, Changanassery

**Project Type:** Academic Software Development Project

## 📜 License

This project is developed for academic and educational purposes.

---

<p align="center">
  <strong>⚡ ZenVolt</strong><br>
  Predict. Monitor. Save Energy.
</p>

<p align="center">
  Built with Flutter & Dart
</p>
