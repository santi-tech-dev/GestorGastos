import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../application/gasto_controller.dart';

class GastoForm extends StatefulWidget {
  const GastoForm({super.key});

  @override
  State<GastoForm> createState() => _GastoFormState();
}

class _GastoFormState extends State<GastoForm> {
  final _formKey = GlobalKey<FormState>();

  final _nombreCtrl = TextEditingController();
  final _montoCtrl = TextEditingController();
  final _categoriaCtrl = TextEditingController();

  DateTime _fecha = DateTime.now();

  @override
  void dispose() {
    _nombreCtrl.dispose();
    _montoCtrl.dispose();
    _categoriaCtrl.dispose();
    super.dispose();
  }

  Future<void> _seleccionarFecha() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _fecha,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        _fecha = picked;
      });
    }
  }

  Future<void> _guardar() async {
    if (!_formKey.currentState!.validate()) return;

    final controller = context.read<GastoController>();

    final nombre = _nombreCtrl.text.trim();
    final categoria = _categoriaCtrl.text.trim();
    final monto = double.parse(_montoCtrl.text.trim());

    await controller.agregarGasto(
      nombre: nombre,
      monto: monto,
      fecha: _fecha,
      categoria: categoria,
    );

    // Limpia el formulario después de guardar
    _nombreCtrl.clear();
    _montoCtrl.clear();
    _categoriaCtrl.clear();
    setState(() {
      _fecha = DateTime.now();
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Gasto agregado correctamente')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final cargando = context.watch<GastoController>().cargando;

    return Card(
      margin: const EdgeInsets.all(12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _nombreCtrl,
                decoration: const InputDecoration(
                  labelText: 'Nombre del gasto',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Ingresa un nombre';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _montoCtrl,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: 'Monto',
                  prefixText: '\$ ',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Ingresa un monto';
                  }
                  final parsed = double.tryParse(value.trim());
                  if (parsed == null || parsed <= 0) {
                    return 'Monto inválido';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _categoriaCtrl,
                decoration: const InputDecoration(
                  labelText: 'Categoría',
                  hintText: 'Alimentos, Transporte, Renta...',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Ingresa una categoría';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Text(
                    'Fecha: ${_fecha.toString().split(' ').first}',
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: _seleccionarFecha,
                    child: const Text('Cambiar fecha'),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: cargando ? null : _guardar,
                  icon: cargando
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.save),
                  label: Text(cargando ? 'Guardando...' : 'Agregar gasto'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}