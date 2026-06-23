import 'package:flutter_application_1/features/auth/pressentaion/auth-cubit/signin_state.dart';
import 'package:flutter_application_1/core/function/secure_storage_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpCubit extends Cubit<SignUpState> {
  SignUpCubit() : super(SignUpInitial());

  void signUp({
    required String name,
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    emit(SignUpLoading());

    try {
      // التحقق من صحة البيانات
      if (name.isEmpty ||
          email.isEmpty ||
          password.isEmpty ||
          confirmPassword.isEmpty) {
        emit(SignUpError('All fields are required'));
        return;
      }

      if (name.length < 3) {
        emit(SignUpError('Name must be at least 3 characters'));
        return;
      }

      if (!email.contains('@') || !email.contains('.')) {
        emit(SignUpError('Please enter a valid email'));
        return;
      }

      if (password != confirmPassword) {
        emit(SignUpError('Passwords do not match'));
        return;
      }

      if (password.length < 6) {
        emit(SignUpError('Password must be at least 6 characters'));
        return;
      }

      // محاكاة API / Firebase - في تطبيق حقيقي ستتصل بـ Backend
      await Future.delayed(const Duration(seconds: 2));

      // حفظ البيانات بآمان (بدون حفظ كلمة المرور)
      await SecureStorageService.saveUserEmail(email);
      await SecureStorageService.saveUserId(
        'user_${DateTime.now().millisecondsSinceEpoch}',
      );
      await SecureStorageService.saveAuthToken(
        'user_token_${DateTime.now().millisecondsSinceEpoch}',
      );

      emit(SignUpSuccess());
    } catch (e) {
      emit(SignUpError('SignUp failed: ${e.toString()}'));
    }
  }
}
