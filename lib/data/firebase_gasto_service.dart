import 'package:cloud_firestore/cloud_firestore.dart';
import '../domain/gasto.dart';

class FirebaseGastoService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  CollectionReference get _gastosRef => _db.collection('gastos');

  Future<void> agregarGasto({
    required String nombre,
    required double monto,
    required DateTime fecha,
    required String categoria,
  }) async {
    await _gastosRef.add({
      'nombre': nombre,
      'monto': monto,
      'fecha': fecha,
      'categoria': categoria,
    });
  }

  Stream<List<Gasto>> gastosStream() {
    return _gastosRef
        .orderBy('fecha', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) =>
              Gasto.fromMap(doc.id, doc.data() as Map<String, dynamic>))
          .toList();
    });
  }
}