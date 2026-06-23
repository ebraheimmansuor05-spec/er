import 'package:flutter_application_1/features/auth/pressentaion/views/BottomNavigationScreen.dart';
import 'package:flutter_application_1/features/auth/pressentaion/views/presention/profil.dart';
import 'package:flutter_application_1/features/auth/pressentaion/views/sign-up.dart';
import 'package:flutter_application_1/features/home/presentaion/Checkout%20Screen.dart';
import 'package:flutter_application_1/features/home/presentaion/carde_sckren.dart';
import 'package:flutter_application_1/features/home/presentaion/home_sckreen.dart';
import 'package:flutter_application_1/features/onbording/presentaion/views/onbordingview.dart';
import 'package:flutter_application_1/features/auth/pressentaion/views/login.dart';
import 'package:flutter_application_1/features/auth/pressentaion/views/welcome.dart';
import 'package:flutter_application_1/features/auth/splas.dart';
import 'package:go_router/go_router.dart';

final GoRouter router = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => Splas()),
    GoRoute(path: '/onboarding', builder: (context, state) => Onbordingview()),
    GoRoute(path: '/SignUP', builder: (context, state) => SignUP()),
    GoRoute(path: '/Welcome', builder: (context, state) => Welcome()),
    GoRoute(path: '/Login', builder: (context, state) => Login()),
    GoRoute(path: '/Home', builder: (context, state) => const HomeScreen()),
    GoRoute(
      path: '/bottomnav',
      builder: (context, state) => const BottomNavScreen(),
    ),
    GoRoute(path: '/Cart', builder: (context, state) => const CartScreen()),
    GoRoute(
      path: '/Profile',
      builder: (context, state) => const ProfileScreen(),
    ),
    GoRoute(
      path: '/Checkout',
      builder: (context, state) => const CheckoutScreen(),
    ),
  ],
);
