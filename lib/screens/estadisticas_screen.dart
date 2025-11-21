import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/producto_provider.dart';
import '../database/database_helper.dart';
import '../utils/colors.dart';
import '../widgets/estadistica_card.dart';

class EstadisticasScreen extends StatefulWidget {
  const EstadisticasScreen({super.key});

  @override
  _EstadisticasScreenState createState() => _EstadisticasScreenState();
}

class _EstadisticasScreenState extends State<EstadisticasScreen> {
  Map<String, dynamic>? _estadisticas;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _cargarEstadisticas();
  }

  Future<void> _cargarEstadisticas() async {
    setState(() => _isLoading = true);
    try {
      final stats = await DatabaseHelper.instance.getEstadisticas();
      setState(() {
        _estadisticas = stats;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final currencyFormat = NumberFormat.currency(symbol: '\$', decimalDigits: 2);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _cargarEstadisticas,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Título
                    const Text(
                      'Resumen General',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Tarjetas de estadísticas
                    GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 1.1,
                      children: [
                        EstadisticaCard(
                          titulo: 'Total Productos',
                          valor: '${_estadisticas?['totalProductos'] ?? 0}',
                          icon: Icons.inventory_2,
                          color: AppColors.primary,
                        ),
                        EstadisticaCard(
                          titulo: 'Valor Total',
                          valor: currencyFormat.format(
                            _estadisticas?['valorTotal'] ?? 0,
                          ),
                          icon: Icons.attach_money,
                          color: AppColors.success,
                        ),
                        EstadisticaCard(
                          titulo: 'Ganancias',
                          valor: currencyFormat.format(
                            _estadisticas?['gananciasRealizadas'] ?? 0,
                          ),
                          icon: Icons.trending_up,
                          color: Colors.green,
                        ),
                        EstadisticaCard(
                          titulo: 'Stock Bajo',
                          valor: '${_estadisticas?['productosBajoStock'] ?? 0}',
                          icon: Icons.warning,
                          color: AppColors.warning,
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    // Productos con stock bajo
                    const Text(
                      'Productos con Stock Bajo',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Consumer<ProductoProvider>(
                      builder: (context, provider, child) {
                        final productosBajoStock = provider.getProductosBajoStock();

                        if (productosBajoStock.isEmpty) {
                          return Card(
                            child: Padding(
                              padding: const EdgeInsets.all(20),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.check_circle,
                                    color: AppColors.success,
                                    size: 32,
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: Text(
                                      'Todos los productos tienen stock suficiente',
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: Colors.grey[700],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }

                        return ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: productosBajoStock.length,
                          itemBuilder: (context, index) {
                            final producto = productosBajoStock[index];
                            return Card(
                              elevation: 1,
                              margin: const EdgeInsets.only(bottom: 8),
                              child: ListTile(
                                leading: CircleAvatar(
                                  backgroundColor: AppColors.warning.withOpacity(0.1),
                                  child: const Icon(
                                    Icons.warning,
                                    color: AppColors.warning,
                                  ),
                                ),
                                title: Text(
                                  producto.nombre,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                subtitle: Text(producto.categoria),
                                trailing: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.getStockColor(producto.cantidad)
                                        .withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: Text(
                                    '${producto.cantidad}',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.getStockColor(producto.cantidad),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
