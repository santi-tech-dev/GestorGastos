import 'dart:async';
import 'package:flutter/material.dart';
import '../data/firebase_gasto_service.dart';
import '../domain/gasto.dart';

class GastoController extends ChangeNotifier {
  final FirebaseGastoService _service;

  GastoController(this._service) {
    _escucharGastos();
  }

  List<Gasto> _gastos = [];
  List<Gasto> get gastos => _gastos;

  bool _cargando = false;
  bool get cargando => _cargando;

  StreamSubscription<List<Gasto>>? _sub;

  void _escucharGastos() {
    _sub = _service.gastosStream().listen((data) {
      _gastos = data;
      notifyListeners();
    });
  }

  Future<void> agregarGasto({
    required String nombre,
    required double monto,
    required DateTime fecha,
    required String categoria,
  }) async {
    _cargando = true;
    notifyListeners();

    await _service.agregarGasto(
      nombre: nombre,
      monto: monto,
      fecha: fecha,
      categoria: categoria,
    );

    _cargando = false;
    notifyListeners();
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }
}