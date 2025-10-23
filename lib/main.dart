import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:taskmanagementsystem/models/task.dart';
import 'package:taskmanagementsystem/models/user.dart';
import 'package:taskmanagementsystem/stores/task_store.dart';
import 'package:taskmanagementsystem/stores/user_store.dart';
import 'package:taskmanagementsystem/services/task_service.dart';
import 'package:taskmanagementsystem/services/auth_service.dart';
import 'package:taskmanagementsystem/utils/constants.dart';
import 'package:taskmanagementsystem/views/login_screen.dart';
import 'package:taskmanagementsystem/views/task_list_screen.dart';

// Global stores
late TaskStore taskStore;
late UserStore userStore;

// Services
late TaskService taskService;
late AuthService authService;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Hive
  await Hive.initFlutter();
  
  // Register adapters
  Hive.registerAdapter(TaskAdapter());
  Hive.registerAdapter(PriorityAdapter());
  Hive.registerAdapter(UserAdapter());
  
  taskService = TaskService();
  authService = AuthService();
  await taskService.init();
  await authService.init();
  
  // Initialize stores
  taskStore = TaskStore(taskService: taskService);
  userStore = UserStore(authService: authService);
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStrings.appTitle,
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const AuthWrapper(),
    );
  }
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    // Check if user is already authenticated
    if (authService.isAuthenticated()) {
      final user = authService.getCurrentUser();
      if (user != null) {
        // User is logged in, restore session
        userStore.currentUser = user;
        userStore.isAuthenticated = true;
        // Load user's tasks
        taskStore.loadTasks(user);
        return const TaskListScreen();
      }
    }
    // User is not authenticated, show login screen
    return LoginScreen();
  }
}