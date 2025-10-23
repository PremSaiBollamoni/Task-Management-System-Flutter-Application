import 'package:hive/hive.dart';
import 'package:taskmanagementsystem/models/user.dart';
import 'package:uuid/uuid.dart';

class AuthService {
  late Box<User> _userBox;
  late Box _authBox;

  // Initialize Hive box for users
  Future<void> init() async {
    _userBox = await Hive.openBox<User>('users');
    _authBox = await Hive.openBox('auth');
  }

  // Simulate sending OTP
  Future<void> sendOtp(String phoneNumber) async {
    // In a real app, this would call an API to send OTP via SMS
    await Future.delayed(const Duration(milliseconds: 500));
  }

  // Login or register user
  Future<User> loginOrRegister(String phoneNumber) async {
    // Check if user already exists
    User? existingUser;
    for (var user in _userBox.values) {
      if (user.phoneNumber == phoneNumber) {
        existingUser = user;
        break;
      }
    }

    User currentUser;
    if (existingUser != null) {
      // User exists, return existing user
      currentUser = existingUser;
    } else {
      // User doesn't exist, create new user
      final newUser = User(
        id: const Uuid().v4(),
        phoneNumber: phoneNumber,
        name: 'User ${phoneNumber.substring(phoneNumber.length - 4)}', // Simple name based on phone number
      );
      
      await _userBox.put(newUser.id, newUser);
      currentUser = newUser;
    }
    
    // Save current user ID for persistence
    await _authBox.put('currentUserId', currentUser.id);
    return currentUser;
  }

  // Get current logged-in user
  User? getCurrentUser() {
    final userId = _authBox.get('currentUserId');
    if (userId != null) {
      return _userBox.get(userId);
    }
    return null;
  }

  // Check if user is authenticated
  bool isAuthenticated() {
    return _authBox.get('currentUserId') != null;
  }

  // Logout user
  Future<void> logout() async {
    // Clear the current user ID
    await _authBox.delete('currentUserId');
  }

  // Close the Hive box
  Future<void> close() async {
    await _userBox.close();
    await _authBox.close();
  }
}