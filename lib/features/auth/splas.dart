import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/function/navigation.dart';
import 'package:flutter_application_1/core/function/secure_storage_service.dart';
import 'package:flutter_application_1/core/utils/appassets.dart';
import 'package:flutter_application_1/features/auth/pressentaion/auth-cubit/auth_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Splas extends StatefulWidget {
  const Splas({super.key});

  @override
  State<Splas> createState() => _SplasState();
}

class _SplasState extends State<Splas> {
  @override
  void initState() {
    super.initState();
    _checkAuthStatus();
  }

  void _checkAuthStatus() async {
    await Future.delayed(const Duration(seconds: 2));

    try {
      // التحقق من وجود جلسة محفوظة بآمان
      final isLoggedIn = await SecureStorageService.isUserLoggedIn();

      if (!mounted) return;

      if (isLoggedIn) {
        // تحديث حالة AuthCubit
        context.read<AuthCubit>().checkAuthStatus();
        castomreplesmantnaveget(context, '/Home');
      } else {
        castomreplesmantnaveget(context, '/onboarding');
      }
    } catch (e) {
      if (!mounted) return;
      print('Error checking auth status: $e');
      // في حالة الخطأ، اذهب إلى onboarding
      castomreplesmantnaveget(context, '/onboarding');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal,
      body: Center(
        child: Image.asset(Assets.imdgesSplash, width: 500, height: 500),
      ),
    );
  }
}
