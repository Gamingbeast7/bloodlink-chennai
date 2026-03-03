import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../features/auth/presentation/login_screen.dart';
import '../features/auth/presentation/donor_registration_screen.dart';
import '../features/auth/presentation/otp_screen.dart';
import '../features/donor/presentation/donor_dashboard_screen.dart';
import '../features/auth/presentation/recipient_registration_screen.dart';
import '../features/auth/presentation/role_selection_screen.dart';
import '../features/donor/presentation/request_detail_screen.dart';
import '../features/recipient/presentation/create_request_screen.dart';
import '../features/recipient/presentation/recipient_dashboard_screen.dart';
import '../features/auth/presentation/splash_screen.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/otp',
        builder: (context, state) => const OtpScreen(),
      ),
      GoRoute(
        path: '/role-selection',
        builder: (context, state) => const RoleSelectionScreen(),
      ),
      GoRoute(
        path: '/donor-registration',
        builder: (context, state) => const DonorRegistrationScreen(),
      ),
      GoRoute(
        path: '/recipient-registration',
        builder: (context, state) => const RecipientRegistrationScreen(),
      ),
      GoRoute(
        path: '/donor-dashboard',
        builder: (context, state) => const DonorDashboardScreen(),
      ),
      GoRoute(
        path: '/recipient-dashboard',
        builder: (context, state) => const RecipientDashboardScreen(),
      ),
      GoRoute(
        path: '/create-request',
        builder: (context, state) => const CreateRequestScreen(),
      ),
      GoRoute(
        path: '/request-detail',
        builder: (context, state) => const DonorRequestDetailScreen(),
      ),
    ],
  );
}
