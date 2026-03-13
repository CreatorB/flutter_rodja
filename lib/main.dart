import 'package:flutter/material.dart';
import 'package:rodja/src/constants/app_env.dart';
import 'package:rodja/src/ui/pages/main_navigation_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rodja',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.red,
          primary: Colors.red,
          secondary: Colors.redAccent,
          surface: Colors.white,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.red,
          foregroundColor: Colors.white,
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          selectedItemColor: Colors.red,
          unselectedItemColor: Colors.grey,
        ),
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      home: isDevEnv
          ? Banner(
              message: 'DEV',
              location: BannerLocation.topEnd,
              color: Colors.orange,
              child: const MainNavigationPage(),
            )
          : const MainNavigationPage(),
    );
  }
}
