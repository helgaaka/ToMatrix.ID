import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/task_provider.dart';
import 'screens/main_navigation.dart';
import 'screens/splash_screen.dart';
import 'screens/input_name.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  runApp(
    ChangeNotifierProvider(
      create: (context) => TaskProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ToMatrix.ID',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      darkTheme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF121212),
        primaryColor: const Color(0xFF007BFF),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF007BFF),
          secondary: Color(0xFF1ABC9C),
          surface: Color(0xFF1E1E1E),
          error: Color(0xFFE74C3C),
          onPrimary: Colors.white,
          onSecondary: Colors.black,
          onSurface: Color(0xFFE0E0E0),
          onError: Colors.white,
          background: Color(0xFF121212),
          onBackground: Color(0xFFE0E0E0),
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Color(0xFF007BFF),
          foregroundColor: Colors.white,
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Color(0xFF1E1E1E),
          selectedItemColor: Color(0xFF007BFF),
          unselectedItemColor: Colors.grey,
          type: BottomNavigationBarType.fixed,
        ),
      ),
      initialRoute: '/splash',
      routes: {
        '/splash': (context) => const SplashScreen(),
        '/input_name': (context) => const InputNameScreen(),
        '/dashboard': (context) {
          final name = ModalRoute.of(context)?.settings.arguments as String?;
          return MainNavigation(userName: name ?? "");
        },
      },
    );
  }
}