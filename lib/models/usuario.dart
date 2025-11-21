class Usuario {
  final int? id;
  final String username;
  final String password;
  final String nombre;
  final String rol; // 'admin' o 'empleado'
  final bool activo;
  final DateTime fechaCreacion;

  Usuario({
    this.id,
    required this.username,
    required this.password,
    required this.nombre,
    required this.rol,
    this.activo = true,
    DateTime? fechaCreacion,
  }) : fechaCreacion = fechaCreacion ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'username': username,
      'password': password,
      'nombre': nombre,
      'rol': rol,
      'activo': activo ? 1 : 0,
      'fecha_creacion': fechaCreacion.toIso8601String(),
    };
  }

  factory Usuario.fromMap(Map<String, dynamic> map) {
    return Usuario(
      id: map['id'],
      username: map['username'],
      password: map['password'],
      nombre: map['nombre'],
      rol: map['rol'],
      activo: map['activo'] == 1,
      fechaCreacion: DateTime.parse(map['fecha_creacion']),
    );
  }

  bool esAdmin() => rol == 'admin';
  bool esEmpleado() => rol == 'empleado';

  Usuario copyWith({
    int? id,
    String? username,
    String? password,
    String? nombre,
    String? rol,
    bool? activo,
    DateTime? fechaCreacion,
  }) {
    return Usuario(
      id: id ?? this.id,
      username: username ?? this.username,
      password: password ?? this.password,
      nombre: nombre ?? this.nombre,
      rol: rol ?? this.rol,
      activo: activo ?? this.activo,
      fechaCreacion: fechaCreacion ?? this.fechaCreacion,
    );
  }
}
