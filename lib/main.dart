import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hello_count/screens/home_screen.dart';
import 'package:hello_count/providers/counter_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // ARCHITECTURE: Using Provider for state management as per user decision
    return ChangeNotifierProvider(
      create: (context) => CounterProvider(),
      child: MaterialApp(
        title: 'HelloCount',
        // ARCHITECTURE: Material 3 theming with ColorScheme.fromSeed
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          appBarTheme: const AppBarTheme(
            centerTitle: true,
          ),
        ),
        home: const HomeScreen(),
      ),
    );
  }
}