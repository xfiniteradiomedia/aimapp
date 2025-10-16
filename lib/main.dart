
import 'package:aim2025/providers/theme_provider.dart';
import 'package:aim2025/router/app_router.dart';
import 'package:aim2025/services/auth_service.dart';
import 'package:aim2025/services/chat_service.dart';
import 'package:aim2025/services/friends_service.dart';
import 'package:aim2025/services/user_service.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late final AppRouter _appRouter;
  final AuthService _authService = AuthService();

  @override
  void initState() {
    super.initState();
    _appRouter = AppRouter(authService: _authService);
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        Provider<AuthService>.value(value: _authService),
        Provider<UserService>(create: (_) => UserService()),
        Provider<FriendsService>(create: (_) => FriendsService()),
        Provider<ChatService>(create: (_) => ChatService()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          const Color primarySeedColor = Colors.deepPurple;

          // Define a common TextTheme
          final TextTheme appTextTheme = TextTheme(
            displayLarge:
                GoogleFonts.oswald(fontSize: 57, fontWeight: FontWeight.bold),
            titleLarge:
                GoogleFonts.roboto(fontSize: 22, fontWeight: FontWeight.w500),
            bodyMedium: GoogleFonts.openSans(fontSize: 14),
          );

          // Light Theme
          final ThemeData lightTheme = ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: primarySeedColor,
              brightness: Brightness.light,
            ),
            textTheme: appTextTheme,
            appBarTheme: AppBarTheme(
              backgroundColor: primarySeedColor,
              foregroundColor: Colors.white,
              titleTextStyle: GoogleFonts.oswald(
                  fontSize: 24, fontWeight: FontWeight.bold),
            ),
            elevatedButtonTheme: ElevatedButtonThemeData(
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor: primarySeedColor,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                textStyle: GoogleFonts.roboto(
                    fontSize: 16, fontWeight: FontWeight.w500),
              ),
            ),
          );

          final darkColorScheme = ColorScheme.fromSeed(
            seedColor: primarySeedColor,
            brightness: Brightness.dark,
          );

          // Dark Theme
          final ThemeData darkTheme = ThemeData(
            useMaterial3: true,
            colorScheme: darkColorScheme,
            textTheme: appTextTheme,
            appBarTheme: AppBarTheme(
              backgroundColor: Colors.grey[900],
              foregroundColor: Colors.white,
              titleTextStyle: GoogleFonts.oswald(
                  fontSize: 24, fontWeight: FontWeight.bold),
            ),
            elevatedButtonTheme: ElevatedButtonThemeData(
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.black,
                backgroundColor: darkColorScheme.primaryContainer,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                textStyle: GoogleFonts.roboto(
                    fontSize: 16, fontWeight: FontWeight.w500),
              ),
            ),
          );

          return MaterialApp.router(
            title: 'AIM2025',
            theme: lightTheme,
            darkTheme: darkTheme,
            themeMode: themeProvider.themeMode,
            routerConfig: _appRouter.router,
          );
        },
      ),
    );
  }
}
