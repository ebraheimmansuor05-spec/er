import 'package:flutter_application_1/features/auth/pressentaion/auth-cubit/loginstate.dart';
import 'package:flutter_application_1/core/function/secure_storage_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());

  void login({required String email, required String password}) {
    emit(LoginLoading());

    // محاكاة API / Firebase - في التطبيق الحقيقي ستتصل بـ Backend API
    Future.delayed(const Duration(seconds: 2), () async {
      try {
        // التحقق من البيانات (في التطبيق الحقيقي، هذا سيأتي من API)
        if (email.isNotEmpty && password.isNotEmpty && email.contains('@')) {
          // حفظ البيانات بآمان
          await SecureStorageService.saveUserEmail(email);
          await SecureStorageService.saveAuthToken(
            'user_token_${DateTime.now().millisecondsSinceEpoch}',
          );
          await SecureStorageService.saveUserId('user_123');

          emit(LoginSuccess());
        } else {
          emit(LoginError('Invalid email or password'));
        }
      } catch (e) {
        emit(LoginError('Login failed: ${e.toString()}'));
      }
    });
  }

  Future<bool> isUserAlreadyLoggedIn() async {
    return await SecureStorageService.isUserLoggedIn();
  }

  void logout() async {
    emit(LoginLoading());
    try {
      await SecureStorageService.deleteAllSecureData();
      emit(LoginInitial());
    } catch (e) {
      emit(LoginError('Logout failed: ${e.toString()}'));
    }
  }
}
