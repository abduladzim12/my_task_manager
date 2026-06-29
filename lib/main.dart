import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'firebase_options.dart';
import 'pages/login_page.dart';
import 'pages/task_page.dart';
import 'widgets/app_styles.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  } catch (_) {}

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final hasFirebaseApp = Firebase.apps.isNotEmpty;

    return MaterialApp(
      title: 'My Task Manager',
      theme: ThemeData(
        scaffoldBackgroundColor: AppStyles.background,
        primaryColor: AppStyles.primary,
        colorScheme: ColorScheme.fromSeed(seedColor: AppStyles.primary),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppStyles.surface,
          centerTitle: false,
          elevation: 0,
          foregroundColor: AppStyles.textPrimary,
          iconTheme: IconThemeData(color: AppStyles.primary),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: AppStyles.surface,
          contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppStyles.borderRadius),
            borderSide: const BorderSide(color: AppStyles.border),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppStyles.borderRadius),
            borderSide: const BorderSide(color: AppStyles.primary),
          ),
          labelStyle: const TextStyle(color: AppStyles.textSecondary),
        ),
        textTheme: const TextTheme(
          headlineLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.w700, color: AppStyles.textPrimary),
          titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppStyles.textPrimary),
          bodyLarge: TextStyle(fontSize: 16, color: AppStyles.textPrimary),
          bodyMedium: TextStyle(fontSize: 14, color: AppStyles.textSecondary),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(style: AppStyles.primaryButtonStyle),
      ),
      home: hasFirebaseApp
          ? StreamBuilder<User?>(
              stream: FirebaseAuth.instance.authStateChanges(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Scaffold(body: Center(child: CircularProgressIndicator()));
                }

                if (snapshot.hasData && snapshot.data != null) {
                  return const TaskPage();
                }

                return const LoginPage();
              },
            )
          : const LoginPage(),
    );
  }
}
