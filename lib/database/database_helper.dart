import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:flutter/foundation.dart';
import '../models/producto.dart';
import '../models/movimiento.dart';
import '../models/usuario.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('inventario.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 3,
      onCreate: _createDB,
      onUpgrade: _onUpgrade,
    );
  }

  Future _createDB(Database db, int version) async {
    const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    const textType = 'TEXT NOT NULL';
    const integerType = 'INTEGER NOT NULL';
    const realType = 'REAL NOT NULL';

    // Tabla usuarios
    await db.execute('''
      CREATE TABLE usuarios (
        id $idType,
        username $textType UNIQUE,
        password $textType,
        nombre $textType,
        rol $textType,
        activo INTEGER DEFAULT 1,
        fecha_creacion $textType
      )
    ''');

    await db.execute('''
      CREATE TABLE productos (
        id $idType,
        nombre $textType,
        descripcion TEXT,
        cantidad $integerType DEFAULT 0,
        precio_compra $realType DEFAULT 0,
        precio_venta $realType,
        categoria TEXT DEFAULT 'General',
        fecha_ingreso $textType
      )
    ''');

    await db.execute('''
      CREATE TABLE movimientos (
        id $idType,
        id_producto $integerType,
        tipo $textType,
        cantidad $integerType,
        fecha $textType,
        usuario_id INTEGER,
        FOREIGN KEY (id_producto) REFERENCES productos(id) ON DELETE CASCADE,
        FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE SET NULL
      )
    ''');

    // Crear índices
    await db.execute('CREATE INDEX idx_usuarios_username ON usuarios(username)');
    await db.execute('CREATE INDEX idx_productos_nombre ON productos(nombre)');
    await db.execute('CREATE INDEX idx_productos_categoria ON productos(categoria)');
    await db.execute('CREATE INDEX idx_movimientos_producto ON movimientos(id_producto)');
    await db.execute('CREATE INDEX idx_movimientos_fecha ON movimientos(fecha)');
    await db.execute('CREATE INDEX idx_movimientos_usuario ON movimientos(usuario_id)');

    // Crear usuario admin por defecto
    await db.insert('usuarios', {
      'username': 'admin',
      'password': 'admin123',
      'nombre': 'Administrador',
      'rol': 'admin',
      'activo': 1,
      'fecha_creacion': DateTime.now().toIso8601String(),
    });
  }

  Future _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      // Agregar tabla usuarios
      await db.execute('''
        CREATE TABLE usuarios (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          username TEXT NOT NULL UNIQUE,
          password TEXT NOT NULL,
          nombre TEXT NOT NULL,
          rol TEXT NOT NULL,
          activo INTEGER DEFAULT 1,
          fecha_creacion TEXT NOT NULL
        )
      ''');

      // Agregar columna usuario_id a movimientos
      await db.execute('ALTER TABLE movimientos ADD COLUMN usuario_id INTEGER');

      // Crear índices
      await db.execute('CREATE INDEX idx_usuarios_username ON usuarios(username)');
      await db.execute('CREATE INDEX idx_movimientos_usuario ON movimientos(usuario_id)');

      // Crear usuario admin por defecto
      await db.insert('usuarios', {
        'username': 'admin',
        'password': 'admin123',
        'nombre': 'Administrador',
        'rol': 'admin',
        'activo': 1,
        'fecha_creacion': DateTime.now().toIso8601String(),
      });
    }
    
    if (oldVersion < 3) {
      // Migración completa: recrear tabla productos con nuevos campos
      await db.execute('ALTER TABLE productos RENAME TO productos_old');
      
      // Crear nueva tabla con los campos correctos
      await db.execute('''
        CREATE TABLE productos (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          nombre TEXT NOT NULL,
          descripcion TEXT,
          cantidad INTEGER NOT NULL DEFAULT 0,
          precio_compra REAL DEFAULT 0,
          precio_venta REAL,
          categoria TEXT DEFAULT 'General',
          fecha_ingreso TEXT NOT NULL
        )
      ''');
      
      // Migrar datos de la tabla antigua a la nueva
      await db.execute('''
        INSERT INTO productos (id, nombre, descripcion, cantidad, precio_compra, precio_venta, categoria, fecha_ingreso)
        SELECT id, nombre, descripcion, cantidad, precio * 0.6, precio, categoria, fecha_ingreso
        FROM productos_old
      ''');
      
      // Eliminar tabla antigua
      await db.execute('DROP TABLE productos_old');
      
      // Recrear índices
      await db.execute('CREATE INDEX idx_productos_nombre ON productos(nombre)');
      await db.execute('CREATE INDEX idx_productos_categoria ON productos(categoria)');
    }
  }

  // ========== OPERACIONES PRODUCTOS ==========

  Future<int> insertProducto(Producto producto) async {
    final db = await database;
    return await db.insert('productos', producto.toMap());
  }

  Future<List<Producto>> getProductos() async {
    final db = await database;
    final result = await db.query(
      'productos',
      orderBy: 'nombre ASC',
    );
    return result.map((map) => Producto.fromMap(map)).toList();
  }

  Future<Producto?> getProducto(int id) async {
    final db = await database;
    final maps = await db.query(
      'productos',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isEmpty) return null;
    return Producto.fromMap(maps.first);
  }

  Future<int> updateProducto(Producto producto) async {
    final db = await database;
    return await db.update(
      'productos',
      producto.toMap(),
      where: 'id = ?',
      whereArgs: [producto.id],
    );
  }

  Future<int> deleteProducto(int id) async {
    final db = await database;
    return await db.delete(
      'productos',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<List<Producto>> buscarProductos(String query) async {
    final db = await database;
    final result = await db.query(
      'productos',
      where: 'nombre LIKE ? OR descripcion LIKE ?',
      whereArgs: ['%$query%', '%$query%'],
    );
    return result.map((map) => Producto.fromMap(map)).toList();
  }

  Future<List<Producto>> getProductosPorCategoria(String categoria) async {
    final db = await database;
    final result = await db.query(
      'productos',
      where: 'categoria = ?',
      whereArgs: [categoria],
      orderBy: 'nombre ASC',
    );
    return result.map((map) => Producto.fromMap(map)).toList();
  }

  // ========== OPERACIONES MOVIMIENTOS ==========

  Future<int> insertMovimiento(Movimiento movimiento) async {
    final db = await database;
    return await db.insert('movimientos', movimiento.toMap());
  }

  Future<List<Movimiento>> getMovimientos() async {
    final db = await database;
    final result = await db.rawQuery('''
      SELECT m.*, p.nombre as nombre_producto, u.nombre as nombre_usuario
      FROM movimientos m
      INNER JOIN productos p ON m.id_producto = p.id
      LEFT JOIN usuarios u ON m.usuario_id = u.id
      ORDER BY m.fecha DESC
    ''');
    return result.map((map) => Movimiento.fromMap(map)).toList();
  }

  Future<List<Movimiento>> getMovimientosByProducto(int idProducto) async {
    final db = await database;
    final result = await db.rawQuery('''
      SELECT m.*, p.nombre as nombre_producto, u.nombre as nombre_usuario
      FROM movimientos m
      INNER JOIN productos p ON m.id_producto = p.id
      LEFT JOIN usuarios u ON m.usuario_id = u.id
      WHERE m.id_producto = ?
      ORDER BY m.fecha DESC
    ''', [idProducto]);
    return result.map((map) => Movimiento.fromMap(map)).toList();
  }

  // ========== OPERACIONES COMPUESTAS ==========

  Future<void> registrarMovimiento(
    int idProducto,
    String tipo,
    int cantidad, {
    int? usuarioId,
  }) async {
    final db = await database;
    
    await db.transaction((txn) async {
      // Registrar movimiento
      await txn.insert('movimientos', {
        'id_producto': idProducto,
        'tipo': tipo,
        'cantidad': cantidad,
        'fecha': DateTime.now().toIso8601String(),
        'usuario_id': usuarioId,
      });

      // Actualizar stock
      final maps = await txn.query(
        'productos',
        where: 'id = ?',
        whereArgs: [idProducto],
      );
      
      if (maps.isNotEmpty) {
        final producto = Producto.fromMap(maps.first);
        final nuevaCantidad = tipo == 'entrada'
            ? producto.cantidad + cantidad
            : producto.cantidad - cantidad;

        await txn.update(
          'productos',
          {'cantidad': nuevaCantidad},
          where: 'id = ?',
          whereArgs: [idProducto],
        );
      }
    });
  }

  Future<Map<String, dynamic>> getEstadisticas() async {
    final db = await database;
    
    final totalProductosResult = await db.rawQuery(
      'SELECT SUM(cantidad) as total FROM productos',
    );
    final totalProductos = totalProductosResult.first['total'] as int? ?? 0;

    final valorTotalResult = await db.rawQuery(
      'SELECT SUM(cantidad * precio_venta) as total FROM productos',
    );
    final valorTotal = (valorTotalResult.first['total'] as num?)?.toDouble() ?? 0.0;

    final productosBajoStockResult = await db.rawQuery(
      'SELECT COUNT(*) as total FROM productos WHERE cantidad < 10',
    );
    final productosBajoStock = productosBajoStockResult.first['total'] as int? ?? 0;

    final totalRegistrosResult = await db.rawQuery(
      'SELECT COUNT(*) as total FROM productos',
    );
    final totalRegistros = totalRegistrosResult.first['total'] as int? ?? 0;

    // Calcular ganancias de las salidas
    final gananciasResult = await db.rawQuery('''
      SELECT SUM(m.cantidad * (p.precio_venta - p.precio_compra)) as total
      FROM movimientos m
      INNER JOIN productos p ON m.id_producto = p.id
      WHERE m.tipo = 'salida'
    ''');
    final gananciasRealizadas = (gananciasResult.first['total'] as num?)?.toDouble() ?? 0.0;

    return {
      'totalProductos': totalProductos,
      'valorTotal': valorTotal,
      'productosBajoStock': productosBajoStock,
      'totalRegistros': totalRegistros,
      'gananciasRealizadas': gananciasRealizadas,
    };
  }

  Future<List<String>> getCategorias() async {
    final db = await database;
    final result = await db.rawQuery(
      'SELECT DISTINCT categoria FROM productos ORDER BY categoria',
    );
    return result.map((map) => map['categoria'] as String).toList();
  }

  // ========== OPERACIONES USUARIOS ==========

  Future<int> insertUsuario(Usuario usuario) async {
    final db = await database;
    return await db.insert('usuarios', usuario.toMap());
  }

  Future<Usuario?> login(String username, String password) async {
    final db = await database;
    
    // Debug: verificar que la tabla existe
    final tables = await db.rawQuery("SELECT name FROM sqlite_master WHERE type='table'");
    debugPrint('Tablas en la BD: $tables');
    
    // Debug: verificar usuarios en la tabla
    final allUsers = await db.query('usuarios');
    debugPrint('Usuarios en BD: ${allUsers.length}');
    for (var user in allUsers) {
      debugPrint('Usuario: ${user['username']} - ${user['nombre']}');
    }
    
    final result = await db.query(
      'usuarios',
      where: 'username = ? AND password = ? AND activo = 1',
      whereArgs: [username, password],
    );
    
    debugPrint('Resultado login para $username: ${result.length} registros');
    
    if (result.isNotEmpty) {
      return Usuario.fromMap(result.first);
    }
    return null;
  }

  Future<List<Usuario>> getUsuarios() async {
    final db = await database;
    final result = await db.query('usuarios', orderBy: 'nombre ASC');
    return result.map((map) => Usuario.fromMap(map)).toList();
  }

  Future<Usuario?> getUsuarioById(int id) async {
    final db = await database;
    final result = await db.query(
      'usuarios',
      where: 'id = ?',
      whereArgs: [id],
    );
    
    if (result.isNotEmpty) {
      return Usuario.fromMap(result.first);
    }
    return null;
  }

  Future<int> updateUsuario(Usuario usuario) async {
    final db = await database;
    return await db.update(
      'usuarios',
      usuario.toMap(),
      where: 'id = ?',
      whereArgs: [usuario.id],
    );
  }

  Future close() async {
    final db = await database;
    db.close();
  }
}
