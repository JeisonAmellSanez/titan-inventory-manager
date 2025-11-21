class Movimiento {
  final int? id;
  final int idProducto;
  final String tipo; // 'entrada' o 'salida'
  final int cantidad;
  final String fecha;
  final int? usuarioId;
  String? nombreProducto; // Para joins
  String? nombreUsuario; // Para joins

  Movimiento({
    this.id,
    required this.idProducto,
    required this.tipo,
    required this.cantidad,
    required this.fecha,
    this.usuarioId,
    this.nombreProducto,
    this.nombreUsuario,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'id_producto': idProducto,
      'tipo': tipo,
      'cantidad': cantidad,
      'fecha': fecha,
      'usuario_id': usuarioId,
    };
  }

  factory Movimiento.fromMap(Map<String, dynamic> map) {
    return Movimiento(
      id: map['id'],
      idProducto: map['id_producto'],
      tipo: map['tipo'],
      cantidad: map['cantidad'],
      fecha: map['fecha'],
      usuarioId: map['usuario_id'],
      nombreProducto: map['nombre_producto'],
      nombreUsuario: map['nombre_usuario'],
    );
  }
}
