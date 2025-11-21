import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../models/producto.dart';
import '../models/movimiento.dart';
import '../providers/movimiento_provider.dart';
import '../providers/producto_provider.dart';
import '../providers/usuario_provider.dart';
import '../database/database_helper.dart';
import '../utils/colors.dart';
import '../widgets/movimiento_item.dart';

class ProductoDetalleScreen extends StatefulWidget {
  final Producto producto;

  const ProductoDetalleScreen({
    super.key,
    required this.producto,
  });

  @override
  _ProductoDetalleScreenState createState() => _ProductoDetalleScreenState();
}

class _ProductoDetalleScreenState extends State<ProductoDetalleScreen> {
  List<Movimiento> _movimientos = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _cargarMovimientos();
  }

  Future<void> _cargarMovimientos() async {
    setState(() => _isLoading = true);
    try {
      final movimientos = await DatabaseHelper.instance
          .getMovimientosByProducto(widget.producto.id!);
      setState(() {
        _movimientos = movimientos;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final currencyFormat = NumberFormat.currency(symbol: '\$', decimalDigits: 2);
    final dateFormat = DateFormat('dd/MM/yyyy');
    final stockColor = AppColors.getStockColor(widget.producto.cantidad);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Detalle del Producto'),
        backgroundColor: AppColors.primary,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Tarjeta de información principal
            Card(
              margin: const EdgeInsets.all(16),
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            widget.producto.nombre,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: stockColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: stockColor, width: 2),
                          ),
                          child: Text(
                            '${widget.producto.cantidad}',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: stockColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      widget.producto.descripcion,
                      style: const TextStyle(
                        fontSize: 16,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const Divider(height: 24),
                    _buildInfoRow(
                      'Categoría',
                      widget.producto.categoria,
                      Icons.category,
                    ),
                    const SizedBox(height: 12),
                    _buildInfoRow(
                      'Precio de Compra',
                      currencyFormat.format(widget.producto.precioCompra),
                      Icons.shopping_cart,
                    ),
                    const SizedBox(height: 12),
                    _buildInfoRow(
                      'Precio de Venta',
                      currencyFormat.format(widget.producto.precioVenta),
                      Icons.attach_money,
                    ),
                    const SizedBox(height: 12),
                    _buildInfoRow(
                      'Ganancia Unitaria',
                      currencyFormat.format(widget.producto.gananciaUnitaria),
                      Icons.trending_up,
                    ),
                    const SizedBox(height: 12),
                    _buildInfoRow(
                      'Valor Total Inventario',
                      currencyFormat.format(widget.producto.valorTotal),
                      Icons.monetization_on,
                    ),
                    const SizedBox(height: 12),
                    _buildInfoRow(
                      'Fecha de Ingreso',
                      dateFormat.format(DateTime.parse(widget.producto.fechaIngreso)),
                      Icons.calendar_today,
                    ),
                  ],
                ),
              ),
            ),
            // Botones de acción
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => _registrarMovimiento('entrada'),
                      icon: const Icon(Icons.add_circle),
                      label: const Text('Entrada'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.success,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => _registrarMovimiento('salida'),
                      icon: const Icon(Icons.remove_circle),
                      label: const Text('Salida'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.danger,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Historial de movimientos
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Historial de Movimientos',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _isLoading
                      ? const Center(
                          child: Padding(
                            padding: EdgeInsets.all(20),
                            child: CircularProgressIndicator(),
                          ),
                        )
                      : _movimientos.isEmpty
                          ? Card(
                              child: Padding(
                                padding: const EdgeInsets.all(20),
                                child: Center(
                                  child: Text(
                                    'No hay movimientos registrados',
                                    style: TextStyle(
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                ),
                              ),
                            )
                          : ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: _movimientos.length,
                              itemBuilder: (context, index) {
                                return MovimientoItem(
                                  movimiento: _movimientos[index],
                                );
                              },
                            ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, IconData icon) {
    return Row(
      children: [
        Icon(icon, size: 20, color: AppColors.primary),
        const SizedBox(width: 12),
        Text(
          '$label: ',
          style: const TextStyle(
            fontSize: 15,
            color: AppColors.textSecondary,
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _registrarMovimiento(String tipo) async {
    final cantidadController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    final resultado = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(tipo == 'entrada' ? 'Registrar Entrada' : 'Registrar Salida'),
        content: Form(
          key: formKey,
          child: TextFormField(
            controller: cantidadController,
            decoration: const InputDecoration(
              labelText: 'Cantidad',
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.number,
            autofocus: true,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Ingrese una cantidad';
              }
              final cantidad = int.tryParse(value);
              if (cantidad == null || cantidad <= 0) {
                return 'Ingrese un número válido';
              }
              if (tipo == 'salida' && cantidad > widget.producto.cantidad) {
                return 'Stock insuficiente';
              }
              return null;
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              if (formKey.currentState!.validate()) {
                Navigator.pop(context, true);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: tipo == 'entrada'
                  ? AppColors.success
                  : AppColors.danger,
            ),
            child: const Text('Guardar'),
          ),
        ],
      ),
    );

    if (resultado == true && mounted) {
      final cantidad = int.parse(cantidadController.text);
      final usuarioId = context.read<UsuarioProvider>().usuarioActual?.id;
      
      try {
        await context.read<MovimientoProvider>().registrarMovimiento(
              widget.producto.id!,
              tipo,
              cantidad,
              usuarioId: usuarioId,
            );
        await context.read<ProductoProvider>().cargarProductos();
        await _cargarMovimientos();

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${tipo == 'entrada' ? 'Entrada' : 'Salida'} registrada correctamente'),
              backgroundColor: AppColors.success,
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error: $e'),
              backgroundColor: AppColors.danger,
            ),
          );
        }
      }
    }
  }
}
