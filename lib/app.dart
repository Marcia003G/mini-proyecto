import 'package:flutter/material.dart';
import 'ui/home/screens/home_screen.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mi Portafolio',

      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        useMaterial3: true,

        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
        ),

        appBarTheme: const AppBarTheme(
          centerTitle: true,
        ),
      ),

      home: const HomeScreen(),
    );
  }
}
