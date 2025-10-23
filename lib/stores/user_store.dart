import 'package:mobx/mobx.dart';
import 'package:taskmanagementsystem/models/user.dart';
import 'package:taskmanagementsystem/services/auth_service.dart';

part 'user_store.g.dart';

class UserStore = _UserStore with _$UserStore;

abstract class _UserStore with Store {
  late final AuthService _authService;

  _UserStore({required AuthService authService}) : _authService = authService;

  @observable
  User? currentUser;

  @observable
  bool isAuthenticated = false;

  @observable
  bool isLoading = false;

  @observable
  String? errorMessage;

  @observable
  String otpCode = '';

  // Simulate sending OTP
  @action
  Future<void> sendOtp(String phoneNumber) async {
    try {
      isLoading = true;
      errorMessage = null;
      
      // In a real app, this would call an API to send OTP
      // For workshop purposes, we'll simulate it
      await _authService.sendOtp(phoneNumber);
      
      // Generate a simulated OTP code (in real app, this would come from backend)
      otpCode = _generateOTP();
    } catch (error) {
      errorMessage = 'Failed to send OTP: ${error.toString()}';
    } finally {
      isLoading = false;
    }
  }

  // Verify OTP
  @action
  Future<void> verifyOtp(String phoneNumber, String enteredOtp) async {
    try {
      isLoading = true;
      errorMessage = null;
      
      // In a real app, this would call an API to verify OTP
      if (enteredOtp == otpCode) {
        // OTP verified, log in or register user
        currentUser = await _authService.loginOrRegister(phoneNumber);
        isAuthenticated = true;
      } else {
        errorMessage = 'Invalid OTP. Please check and try again.';
        return;
      }
    } catch (error) {
      errorMessage = 'Failed to verify OTP: ${error.toString()}';
    } finally {
      isLoading = false;
    }
  }

  // Logout user
  @action
  Future<void> logout() async {
    try {
      isLoading = true;
      errorMessage = null;
      
      // Clear user data
      currentUser = null;
      isAuthenticated = false;
      otpCode = '';
    } catch (error) {
      errorMessage = 'Failed to logout: ${error.toString()}';
    } finally {
      isLoading = false;
    }
  }

  // Generate a simulated 6-digit OTP
  String _generateOTP() {
    // For workshop purposes, return a fixed OTP
    // In production, this would be randomly generated and sent via SMS
    return '123456';
  }
}