import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/order.dart';
import 'new_order.dart';
import 'web_viewer.dart';
import '../widgets/nav_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final Box<Order> box;

  @override
  void initState() {
    super.initState();
    box = Hive.box<Order>('orders');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pedidos - DevBurguer'),
        centerTitle: true,
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(child: Text('DevBurguer')),
            ListTile(
              title: const Text('Website (arquivos originais)'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const WebViewer()),
                );
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: const NavBar(currentIndex: 0),
      body: ValueListenableBuilder<Box<Order>>(
        valueListenable: box.listenable(),
        builder: (context, orders, _) {
          if (orders.isEmpty) {
            return const Center(child: Text('Nenhum pedido registrado'));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: orders.length,
            itemBuilder: (context, index) {
              final order = orders.getAt(index);
              if (order == null) return const SizedBox.shrink();

              return Card(
                margin: const EdgeInsets.symmetric(vertical: 8),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: ListTile(
                  title: Text(order.item),
                  subtitle: Text('Cliente: ${order.customer}\nValor: R\$ ${order.price.toStringAsFixed(2)}'),
                  isThreeLine: true,
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.blue),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => NewOrderScreen(editIndex: index, order: order),
                            ),
                          );
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => orders.deleteAt(index),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const NewOrderScreen())),
        child: const Icon(Icons.add),
      ),
    );
  }
}
