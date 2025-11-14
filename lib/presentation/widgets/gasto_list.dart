import 'package:flutter/material.dart';
import '../../domain/gasto.dart';

class GastoList extends StatelessWidget {
  final List<Gasto> gastos;

  const GastoList({super.key, required this.gastos});

  @override
  Widget build(BuildContext context) {
    if (gastos.isEmpty) {
      return const Center(
        child: Text(
          'Aún no hay gastos registrados',
          style: TextStyle(fontSize: 16),
        ),
      );
    }

    return ListView.builder(
      itemCount: gastos.length,
      itemBuilder: (context, index) {
        final g = gastos[index];
        final fechaStr = g.fecha.toString().split(' ').first;

        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: ListTile(
            title: Text(g.nombre),
            subtitle: Text('${g.categoria} · $fechaStr'),
            trailing: Text(
              '\$${g.monto.toStringAsFixed(2)}',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        );
      },
    );
  }
}