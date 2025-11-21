import 'package:flutter/foundation.dart';
import '../models/producto.dart';
import '../database/database_helper.dart';

class ProductoProvider with ChangeNotifier {
  List<Producto> _productos = [];
  bool _isLoading = false;
  String _filtro = '';
  String _categoriaFiltro = 'Todas';

  List<Producto> get productos {
    var filtered = _productos;

    // Filtrar por categoría
    if (_categoriaFiltro != 'Todas') {
      filtered = filtered.where((p) => p.categoria == _categoriaFiltro).toList();
    }

    // Filtrar por búsqueda
    if (_filtro.isEmpty) return filtered;
    return filtered.where((p) =>
      p.nombre.toLowerCase().contains(_filtro.toLowerCase()) ||
      p.descripcion.toLowerCase().contains(_filtro.toLowerCase())
    ).toList();
  }

  bool get isLoading => _isLoading;
  String get categoriaFiltro => _categoriaFiltro;

  Future<void> cargarProductos() async {
    _isLoading = true;
    notifyListeners();

    try {
      _productos = await DatabaseHelper.instance.getProductos();
    } catch (e) {
      debugPrint('Error cargando productos: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> agregarProducto(Producto producto) async {
    await DatabaseHelper.instance.insertProducto(producto);
    await cargarProductos();
  }

  Future<void> actualizarProducto(Producto producto) async {
    await DatabaseHelper.instance.updateProducto(producto);
    await cargarProductos();
  }

  Future<void> eliminarProducto(int id) async {
    await DatabaseHelper.instance.deleteProducto(id);
    await cargarProductos();
  }

  void setFiltro(String filtro) {
    _filtro = filtro;
    notifyListeners();
  }

  void setCategoriaFiltro(String categoria) {
    _categoriaFiltro = categoria;
    notifyListeners();
  }

  List<Producto> getProductosBajoStock() {
    return _productos.where((p) => p.cantidad < 10).toList();
  }

  double get valorTotalInventario {
    return _productos.fold(0, (sum, p) => sum + p.valorTotal);
  }

  int get totalProductos {
    return _productos.fold(0, (sum, p) => sum + p.cantidad);
  }

  Future<List<String>> getCategorias() async {
    try {
      final categorias = await DatabaseHelper.instance.getCategorias();
      return ['Todas', ...categorias];
    } catch (e) {
      debugPrint('Error obteniendo categorías: $e');
      return ['Todas'];
    }
  }
}
