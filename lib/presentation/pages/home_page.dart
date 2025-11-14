import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../application/gasto_controller.dart';
import '../widgets/gasto_form.dart';
import '../widgets/gasto_list.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<GastoController>();
    final gastos = controller.gastos;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestor de Gastos'),
      ),
      body: Column(
        children: [
          const GastoForm(),
          const SizedBox(height: 4),
          Expanded(
            child: GastoList(gastos: gastos),
          ),
        ],
      ),
    );
  }
}