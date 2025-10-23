# 📋 Task Management System

<div align="center">
  <img src="https://img.shields.io/badge/Flutter-3.19.0-blue?logo=flutter" alt="Flutter Version">
  <img src="https://img.shields.io/badge/Dart-3.3.0-blue?logo=dart" alt="Dart Version">
  <img src="https://img.shields.io/badge/License-MIT-green" alt="License">
  <br>
  <i>A beautiful and efficient task management solution built with Flutter</i>
</div>

---

## 🚀 Key Features

### Modern & Intuitive UI
- **Sleek Material Design 3** with smooth animations
- **Dark/Light theme** support
- **Responsive layout** that works on all devices
- **Beautiful task cards** with priority indicators
- **Animated transitions** between screens

### Secure Authentication
- **Phone number** based authentication
- **OTP verification** (simulated for workshop)
- **Persistent sessions** - stay logged in
- **Secure logout** with session cleanup

### Task Management
- **Create, edit, delete** tasks with ease
- **Rich task details**: title, description, priority, deadline, category
- **Smart filtering** by priority and completion status
- **Powerful search** across all task fields
- **Sorting** by creation date, deadline, or priority
- **Task statistics** dashboard

### Technical Highlights
- **State Management**: MobX for reactive state
- **Local Storage**: Hive for fast, persistent storage
- **Clean Architecture**: Well-organized codebase
- **Type Safety**: Strongly typed models
- **Dependency Injection**: For better testability

---

## 🎨 Screenshots

| Login Screen | OTP Verification | Task List |
|--------------|-----------------|-----------|
| <img src="screenshots/login.png" width="250"> | <img src="screenshots/otp.png" width="250"> | <img src="screenshots/task_list.png" width="250"> |

| Task Creation | Task Details | Statistics |
|---------------|--------------|------------|
| <img src="screenshots/create_task.png" width="250"> | <img src="screenshots/task_details.png" width="250"> | <img src="screenshots/stats.png" width="250"> |

---

## 🛠 Tech Stack

### Core Technologies
- **Flutter 3.19.0** - Cross-platform UI toolkit
- **Dart 3.3.0** - Client-optimized language
- **MobX** - State management
- **Hive** - Lightweight NoSQL database

### Key Dependencies
```yaml
dependencies:
  flutter_mobx: ^2.4.0
  mobx: ^2.3.0
  hive: ^2.2.3
  hive_flutter: ^1.1.0
  intl: ^0.19.0
  form_validator: ^1.1.0
  uuid: ^4.2.2
```

## 🏗 Project Structure

```
lib/
├── main.dart              # App entry point
│
├── models/               # Data models
│   ├── task.dart         # Task model with Hive support
│   └── user.dart         # User model with Hive support
│
├── stores/               # MobX stores
│   ├── task_store.dart   # Task state management
│   └── user_store.dart   # Authentication state
│
├── views/                # UI Screens
│   ├── login_screen.dart
│   ├── otp_screen.dart
│   ├── task_list_screen.dart
│   ├── task_form_screen.dart
│   └── credits_screen.dart
│
├── widgets/              # Reusable components
│   ├── custom_button.dart
│   ├── filter_chip.dart
│   ├── priority_badge.dart
│   ├── search_bar.dart
│   └── task_card.dart
│
├── services/             # Business logic
│   ├── auth_service.dart
│   └── task_service.dart
│
└── utils/                # Utilities
    ├── constants.dart
    └── app_theme.dart
```

## Testing

The application includes unit tests for critical components:
- Task service operations (create, update, delete)
- User store functionality (authentication flow)
- Widget tests for UI components

Run tests with:
```bash
flutter test
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.19.0 or higher)
- Android Studio / VS Code with Flutter plugins
- Android Emulator or physical device

### Installation
```bash
# Clone the repository
git clone https://github.com/yourusername/task-management-system.git

# Install dependencies
flutter pub get

# Generate code for MobX and Hive
dart run build_runner build --delete-conflicting-outputs

# Run the app
flutter run
```

### Running Tests
```bash
# Run all tests
flutter test

# Run specific test file
flutter test test/user_store_test.dart
```

## 🎯 Features in Detail

### Authentication Flow
1. **Phone Number Input**: Enter your mobile number
2. **OTP Verification**: Verify with the received OTP
3. **Session Persistence**: Stay logged in across app restarts
4. **Secure Logout**: Proper session cleanup

### Task Management
- **Create Tasks**: Add detailed tasks with priority and deadlines
- **Edit Tasks**: Update task details anytime
- **Delete Tasks**: Remove tasks with confirmation
- **Mark Complete**: Toggle task completion status

### Smart Filtering & Sorting
- **Filter by**: Priority (Low/Medium/High), Completion (All/Completed/Pending)
- **Sort by**: Creation date, Deadline, or Priority
- **Search**: Find tasks by title or description

### Statistics Dashboard
- Total tasks count
- Completed tasks
- Pending tasks
- Visual progress indicators

## 🏆 Credits

### Development Team
- **Prem Sai Bollamoni** - Lead Developer
- **Centurion University of Technology and Management**

### Special Thanks
- **Dr. N.V.S Shankar**  
  *Assistant Professor, Department of CSE*  
  *Centurion University of Technology and Management*  
  *For invaluable guidance and mentorship in developing this application*

### Technologies Used
- **Flutter** for beautiful, natively compiled applications
- **MobX** for simple, scalable state management
- **Hive** for fast, lightweight local storage

---

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

<div align="center">
  Made with ❤️ using Flutter
</div>