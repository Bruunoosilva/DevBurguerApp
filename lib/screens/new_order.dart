// new_order.dart
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/order.dart';

class NewOrderScreen extends StatefulWidget {
  final int? editIndex;
  final Order? order;
  const NewOrderScreen({super.key, this.editIndex, this.order});

  @override
  State<NewOrderScreen> createState() => _NewOrderScreenState();
}

class _NewOrderScreenState extends State<NewOrderScreen> {
  final _formKey = GlobalKey<FormState>();
  final _customerCtrl = TextEditingController();
  final _itemCtrl = TextEditingController();
  final _priceCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.order != null) {
      _customerCtrl.text = widget.order!.customer;
      _itemCtrl.text = widget.order!.item;
      _priceCtrl.text = widget.order!.price.toString();
    }
  }

  @override
  Widget build(BuildContext context) {
    final box = Hive.box<Order>('orders');

    return Scaffold(

      appBar: AppBar(
        title: Text(widget.order != null ? 'Editar Pedido' : 'Novo Pedido'),
      ),

      body: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0F0F0F), Color(0xFF1B1B1B)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: SafeArea(
          child: Form(
            key: _formKey,
            child: ListView(
              children: [
                TextFormField(
                  controller: _customerCtrl,
                  decoration: const InputDecoration(labelText: 'Cliente'),
                  validator: (v) =>
                  v!.isEmpty ? 'Obrigatório' : null,
                ),
                TextFormField(
                  controller: _itemCtrl,
                  decoration: const InputDecoration(labelText: 'Item'),
                  validator: (v) =>
                  v!.isEmpty ? 'Obrigatório' : null,
                ),
                TextFormField(
                  controller: _priceCtrl,
                  decoration: const InputDecoration(labelText: 'Preço (R\$)'),
                  keyboardType: TextInputType.number,
                  validator: (v) {
                    if (v == null || v.isEmpty) return 'Obrigatório';
                    if (double.tryParse(v) == null) return 'Preço inválido';
                    return null;
                  },
                ),
                const SizedBox(height: 24),

                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      final order = Order(
                        customer: _customerCtrl.text,
                        item: _itemCtrl.text,
                        price: double.parse(_priceCtrl.text),
                      );

                      if (widget.editIndex != null) {
                        box.putAt(widget.editIndex!, order);
                      } else {
                        box.add(order);
                      }

                      Navigator.pop(context);
                    }
                  },
                  child: const Text('Salvar'),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }


}
