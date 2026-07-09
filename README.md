# Fitness Tracker App 🏃‍♂️💪

A beautiful, simple, and clean fitness tracking application built with Flutter. This app allows users to seamlessly log their daily physical activities, monitor calories burned, and track active workout time over a span of days. 

With a focus on privacy and simplicity, all user data is stored entirely offline on the device using SQLite.

## ✨ Features

- **Dashboard Summary:** Get an immediate glance at today's total calories burned and active duration.
- **Weekly Activity Chart:** A sleek, interactive bar chart that visualizes your calorie expenditure over the last 7 days.
- **Log Activities Manually:** A user-friendly form to log exercises by name, duration, and calories burned with a convenient date picker.
- **Activity History:** View a timeline of all your past activities.
- **Swipe to Delete:** Easily manage your history by swiping items away to delete them from your logs.
- **Offline First:** 100% offline functionality. Your data never leaves your device!
- **Modern UI:** Built with Material 3 and an elegant Dark Theme for a premium look and feel.

## 🛠️ Technology Stack

- **Framework:** [Flutter](https://flutter.dev/) (Dart)
- **State Management:** `provider`
- **Local Storage:** `sqflite` & `path_provider`
- **Data Visualization:** `fl_chart`
- **Date Formatting:** `intl`

## 📁 Project Structure

```
lib/
├── database/
│   └── database_helper.dart      # SQLite database initialization and CRUD operations
├── models/
│   └── activity.dart             # Data model for a fitness activity
├── providers/
│   └── fitness_provider.dart     # State management connecting UI to Database
├── screens/
│   ├── dashboard_screen.dart     # Main screen with summary cards and charts
│   ├── history_screen.dart       # List view of all past activities
│   └── log_activity_screen.dart  # Form to input new fitness data
└── main.dart                     # App entry point and theme configuration
```

## 🚀 Getting Started

To run this app locally on your machine, ensure you have Flutter installed.

1. **Clone the repository** (if applicable) or navigate to the project directory:
   ```bash
   cd fitness_tracker
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Run the app:**
   ```bash
   flutter run
   ```

## 🤝 Contributing

Contributions are welcome! If you'd like to add new features such as steps tracking, multi-language support, or Firebase synchronization, feel free to open a pull request or an issue.

## 📝 License

This project is licensed under the MIT License.
