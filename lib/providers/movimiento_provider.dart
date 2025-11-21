import 'package:flutter/foundation.dart';
import '../models/movimiento.dart';
import '../database/database_helper.dart';

class MovimientoProvider with ChangeNotifier {
  List<Movimiento> _movimientos = [];
  bool _isLoading = false;
  String _tipoFiltro = 'Todos'; // 'Todos', 'entrada', 'salida'

  List<Movimiento> get movimientos {
    if (_tipoFiltro == 'Todos') return _movimientos;
    return _movimientos.where((m) => m.tipo == _tipoFiltro).toList();
  }

  bool get isLoading => _isLoading;
  String get tipoFiltro => _tipoFiltro;

  Future<void> cargarMovimientos() async {
    _isLoading = true;
    notifyListeners();

    try {
      _movimientos = await DatabaseHelper.instance.getMovimientos();
    } catch (e) {
      debugPrint('Error cargando movimientos: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> registrarMovimiento(
    int idProducto,
    String tipo,
    int cantidad, {
    int? usuarioId,
  }) async {
    await DatabaseHelper.instance.registrarMovimiento(
      idProducto,
      tipo,
      cantidad,
      usuarioId: usuarioId,
    );
    await cargarMovimientos();
  }

  Future<List<Movimiento>> getMovimientosPorProducto(int idProducto) async {
    return await DatabaseHelper.instance.getMovimientosByProducto(idProducto);
  }

  void setTipoFiltro(String tipo) {
    _tipoFiltro = tipo;
    notifyListeners();
  }

  int get totalEntradas {
    return _movimientos
        .where((m) => m.tipo == 'entrada')
        .fold(0, (sum, m) => sum + m.cantidad);
  }

  int get totalSalidas {
    return _movimientos
        .where((m) => m.tipo == 'salida')
        .fold(0, (sum, m) => sum + m.cantidad);
  }
}
