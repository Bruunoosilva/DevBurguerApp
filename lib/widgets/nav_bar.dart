// lib/widgets/nav_bar.dart
import 'package:flutter/material.dart';
import '../screens/home.dart';
import '../screens/new_order.dart';
import '../screens/login_screen.dart';
import '../screens/web_viewer.dart';

class NavBar extends StatelessWidget {
  final int currentIndex;

  const NavBar({
    super.key,
    required this.currentIndex,
  });

  void _navigate(BuildContext context, int index) {
    if (index == currentIndex) return;

    switch (index) {
      case 0:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const HomeScreen()),
        );
        break;

      case 1:
      // Abre o WebViewer apontando para o cardápio (ajuste o nome do arquivo se necessário)
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const WebViewer(assetPath: 'assets/www/Cardapio.html')),
        );
        break;

      case 2:
      // Tela de novos pedidos (mantém navegação push para voltar fácil)
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const NewOrderScreen()),
        );
        break;

      case 3:
      // Abre a página "Sobre"
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const WebViewer(assetPath: 'assets/www/Sobre.html')),
        );
        break;

      case 4:
      // Conta / Login
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const LoginScreen()),
        );
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: (index) => _navigate(context, index),
      selectedItemColor: Colors.amber[700],
      unselectedItemColor: Colors.white70,
      backgroundColor: Colors.black87,
      type: BottomNavigationBarType.fixed,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Início'),
        BottomNavigationBarItem(icon: Icon(Icons.restaurant_menu), label: 'Cardápio'),
        BottomNavigationBarItem(icon: Icon(Icons.receipt_long), label: 'Pedidos'),
        BottomNavigationBarItem(icon: Icon(Icons.info), label: 'Sobre'),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Conta'),
      ],
    );
  }
}
