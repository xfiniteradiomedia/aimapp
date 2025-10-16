
import 'package:aim2025/screens/auth_wrapper.dart';
import 'package:aim2025/screens/chat_screen.dart';
import 'package:aim2025/screens/conversations_screen.dart';
import 'package:aim2025/screens/edit_profile_screen.dart';
import 'package:aim2025/screens/friends_screen.dart';
import 'package:aim2025/screens/login_screen.dart';
import 'package:aim2025/screens/profile_screen.dart';
import 'package:aim2025/screens/registration_screen.dart';
import 'package:aim2025/screens/settings_screen.dart';
import 'package:aim2025/screens/user_search_screen.dart';
import 'package:aim2025/screens/welcome_screen.dart';
import 'package:aim2025/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  final AuthService authService;

  AppRouter({required this.authService});

  late final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const WelcomeScreen(),
      ),
      GoRoute(
        path: '/auth',
        builder: (context, state) => AuthWrapper(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => RegistrationScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const ConversationsScreen(),
      ),
      GoRoute(
        path: '/friends',
        builder: (context, state) => const FriendsScreen(),
      ),
      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfileScreen(),
      ),
      GoRoute(
        path: '/edit-profile',
        builder: (context, state) => const EditProfileScreen(),
      ),
      GoRoute(
        path: '/search-users',
        builder: (context, state) => const UserSearchScreen(),
      ),
      GoRoute(
        path: '/chat/:receiverEmail',
        builder: (context, state) =>
            ChatScreen(receiverEmail: state.pathParameters['receiverEmail']!),
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
    redirect: (BuildContext context, GoRouterState state) {
      final bool loggedIn = authService.getCurrentUser() != null;
      final bool loggingIn = state.matchedLocation == '/login' ||
          state.matchedLocation == '/register';

      if (!loggedIn) {
        return loggingIn ? null : '/login';
      }

      if (loggingIn) {
        return '/home';
      }

      return null;
    },
    refreshListenable: GoRouterRefreshStream(authService.authStateChanges()),
  );
}

class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    stream.asBroadcastStream().listen((_) => notifyListeners());
  }
}
