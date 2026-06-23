import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_application_1/core/function/secure_storage_service.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());

  // لا تخزن كلمات المرور في الذاكرة - استخدم SecureStorageService فقط

  void signUp({
    required String email,
    required String password,
    required String confirmPassword,
  }) {
    emit(AuthLoading());

    Future.delayed(const Duration(seconds: 1), () async {
      try {
        // التحقق من صحة البيانات
        if (email.isEmpty || password.isEmpty) {
          emit(AuthError('Email and password are required'));
          return;
        }

        if (!email.contains('@')) {
          emit(AuthError('Invalid email format'));
          return;
        }

        if (password != confirmPassword) {
          emit(AuthError('Passwords do not match'));
          return;
        }

        if (password.length < 6) {
          emit(AuthError('Password must be at least 6 characters'));
          return;
        }

        // حفظ البيانات بآمان (بدون حفظ كلمة المرور)
        await SecureStorageService.saveUserEmail(email);
        // في تطبيق حقيقي، ستحصل على token من الـ backend
        await SecureStorageService.saveAuthToken(
          'user_token_${DateTime.now().millisecondsSinceEpoch}',
        );
        await SecureStorageService.saveUserId(
          'user_${DateTime.now().millisecondsSinceEpoch}',
        );

        emit(AuthAuthenticated());
      } catch (e) {
        emit(AuthError('SignUp failed: ${e.toString()}'));
      }
    });
  }

  void login({required String email, required String password}) {
    emit(AuthLoading());

    Future.delayed(const Duration(seconds: 1), () async {
      try {
        // التحقق من صحة البيانات
        if (email.isEmpty || password.isEmpty) {
          emit(AuthError('Email and password are required'));
          return;
        }

        if (!email.contains('@')) {
          emit(AuthError('Invalid email format'));
          return;
        }

        // محاكاة التحقق من البيانات من API
        // في تطبيق حقيقي، ستتحقق من الـ backend
        await SecureStorageService.saveUserEmail(email);
        await SecureStorageService.saveAuthToken(
          'user_token_${DateTime.now().millisecondsSinceEpoch}',
        );
        await SecureStorageService.saveUserId('user_456');

        emit(AuthAuthenticated());
      } catch (e) {
        emit(AuthError('Login failed: ${e.toString()}'));
      }
    });
  }

  Future<void> checkAuthStatus() async {
    try {
      final isLoggedIn = await SecureStorageService.isUserLoggedIn();
      if (isLoggedIn) {
        emit(AuthAuthenticated());
      } else {
        emit(AuthUnauthenticated());
      }
    } catch (e) {
      emit(AuthError('Failed to check auth status: ${e.toString()}'));
    }
  }

  void logout() async {
    emit(AuthLoading());
    try {
      await SecureStorageService.deleteAllSecureData();
      emit(AuthUnauthenticated());
    } catch (e) {
      emit(AuthError('Logout failed: ${e.toString()}'));
    }
  }
}
