// lib/main.dart
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'models/order.dart';
import 'screens/login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  Hive.registerAdapter(OrderAdapter());
  await Hive.openBox<Order>('orders');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DevBurguer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(useMaterial3: false).copyWith(
        appBarTheme: const AppBarTheme(backgroundColor: Color(0xFF1B1B1B)),
        scaffoldBackgroundColor: const Color(0xFF0F0F0F),
        // Definindo a paleta de cores principal
        colorScheme: const ColorScheme.dark().copyWith(
          primary: const Color(0xFFFFB300), // Amarelo forte
          secondary: const Color(0xFFFFD54F), // Amarelo suave
        ),
      ),
      home: const LoginScreen(),
    );
  }
}
