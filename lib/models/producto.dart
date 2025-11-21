class Producto {
  final int? id;
  final String nombre;
  final String descripcion;
  final int cantidad;
  final double precioCompra;
  final double precioVenta;
  final String categoria;
  final String fechaIngreso;

  Producto({
    this.id,
    required this.nombre,
    required this.descripcion,
    required this.cantidad,
    required this.precioCompra,
    required this.precioVenta,
    required this.categoria,
    required this.fechaIngreso,
  });

  // Convertir a Map para SQLite
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'descripcion': descripcion,
      'cantidad': cantidad,
      'precio_compra': precioCompra,
      'precio_venta': precioVenta,
      'categoria': categoria,
      'fecha_ingreso': fechaIngreso,
    };
  }

  // Crear desde Map
  factory Producto.fromMap(Map<String, dynamic> map) {
    return Producto(
      id: map['id'],
      nombre: map['nombre'],
      descripcion: map['descripcion'],
      cantidad: map['cantidad'],
      precioCompra: (map['precio_compra'] ?? 0).toDouble(),
      precioVenta: (map['precio_venta'] ?? map['precio'] ?? 0).toDouble(),
      categoria: map['categoria'],
      fechaIngreso: map['fecha_ingreso'],
    );
  }

  // Copiar con modificaciones
  Producto copyWith({
    int? id,
    String? nombre,
    String? descripcion,
    int? cantidad,
    double? precioCompra,
    double? precioVenta,
    String? categoria,
    String? fechaIngreso,
  }) {
    return Producto(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      descripcion: descripcion ?? this.descripcion,
      cantidad: cantidad ?? this.cantidad,
      precioCompra: precioCompra ?? this.precioCompra,
      precioVenta: precioVenta ?? this.precioVenta,
      categoria: categoria ?? this.categoria,
      fechaIngreso: fechaIngreso ?? this.fechaIngreso,
    );
  }

  double get valorTotal => cantidad * precioVenta;
  double get gananciaUnitaria => precioVenta - precioCompra;
  double get gananciaPotencial => cantidad * gananciaUnitaria;
}
