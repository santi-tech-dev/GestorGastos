class Gasto {
  final String id;
  final String nombre;
  final double monto;
  final DateTime fecha;
  final String categoria;

  Gasto({
    required this.id,
    required this.nombre,
    required this.monto,
    required this.fecha,
    required this.categoria,
  });

  Map<String, dynamic> toMap() {
    return {
      'nombre': nombre,
      'monto': monto,
      'fecha': fecha,
      'categoria': categoria,
    };
  }

  factory Gasto.fromMap(String id, Map<String, dynamic> map) {
    return Gasto(
      id: id,
      nombre: map['nombre'] ?? '',
      monto: (map['monto'] as num).toDouble(),
      fecha: (map['fecha'] as dynamic).toDate(), // Timestamp de Firestore
      categoria: map['categoria'] ?? '',
    );
  }
}