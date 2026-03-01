import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../screens/user_profile_screen.dart';
import '../screens/users_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (context, state) => const UsersScreen()),
      GoRoute(
        path: '/user/:id',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return UserProfileScreen(userId: id);
        },
      ),
    ],
  );
}
