import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:taskmanagementsystem/stores/user_store.dart';
import 'package:taskmanagementsystem/services/auth_service.dart';
import 'package:taskmanagementsystem/models/user.dart';

void main() {
  group('UserStore', () {
    late UserStore userStore;
    late AuthService authService;
    setUp(() async {
      // Initialize Hive for testing
      await Hive.initFlutter();
      Hive.registerAdapter(UserAdapter());
      
      authService = AuthService();
      await authService.init();
      userStore = UserStore(authService: authService);
    });

    tearDown(() async {
      // Clean up after each test
      await authService.close();
    });

    test('should send OTP', () async {
      await userStore.sendOtp('1234567890');
      
      expect(userStore.otpCode, isNotEmpty);
      expect(userStore.otpCode.length, equals(6));
    });

    test('should verify OTP successfully', () async {
      // First send OTP
      await userStore.sendOtp('1234567890');
      final otpCode = userStore.otpCode;
      
      // Then verify OTP
      await userStore.verifyOtp('1234567890', otpCode);
      
      expect(userStore.isAuthenticated, isTrue);
      expect(userStore.currentUser, isNotNull);
    });

    test('should fail to verify invalid OTP', () async {
      // First send OTP
      await userStore.sendOtp('1234567890');
      
      // Then try to verify with wrong OTP
      await userStore.verifyOtp('1234567890', '000000');
      
      expect(userStore.isAuthenticated, isFalse);
      expect(userStore.errorMessage, isNotNull);
    });

    test('should logout user', () async {
      // First authenticate user
      await userStore.sendOtp('1234567890');
      await userStore.verifyOtp('1234567890', userStore.otpCode);
      
      expect(userStore.isAuthenticated, isTrue);
      
      // Then logout
      await userStore.logout();
      
      expect(userStore.isAuthenticated, isFalse);
      expect(userStore.currentUser, isNull);
    });
  });
}