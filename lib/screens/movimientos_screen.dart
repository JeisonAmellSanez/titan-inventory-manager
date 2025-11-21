import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/movimiento_provider.dart';
import '../widgets/movimiento_item.dart';
import '../utils/colors.dart';

class MovimientosScreen extends StatefulWidget {
  const MovimientosScreen({super.key});

  @override
  _MovimientosScreenState createState() => _MovimientosScreenState();
}

class _MovimientosScreenState extends State<MovimientosScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MovimientoProvider>().cargarMovimientos();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          Consumer<MovimientoProvider>(
            builder: (context, provider, child) {
              if (provider.tipoFiltro != 'Todos') {
                return Container(
                  padding: const EdgeInsets.all(16),
                  child: Chip(
                    label: Text(
                      'Filtro: ${provider.tipoFiltro == "entrada" ? "Entradas" : "Salidas"}',
                    ),
                    onDeleted: () {
                      provider.setTipoFiltro('Todos');
                    },
                    deleteIcon: const Icon(Icons.close, size: 18),
                  ),
                );
              }
              return const SizedBox.shrink();
            },
          ),
          Expanded(
            child: Consumer<MovimientoProvider>(
              builder: (context, provider, child) {
                if (provider.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (provider.movimientos.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.swap_vert,
                          size: 80,
                          color: Colors.grey[400],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No hay movimientos registrados',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: provider.movimientos.length,
                  itemBuilder: (context, index) {
                    return MovimientoItem(
                      movimiento: provider.movimientos[index],
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _mostrarFiltros() {
    final provider = context.read<MovimientoProvider>();
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Filtrar por tipo',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            ListTile(
              title: const Text('Todos'),
              trailing: provider.tipoFiltro == 'Todos'
                  ? const Icon(Icons.check, color: AppColors.primary)
                  : null,
              onTap: () {
                provider.setTipoFiltro('Todos');
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.add_circle, color: AppColors.success),
              title: const Text('Entradas'),
              trailing: provider.tipoFiltro == 'entrada'
                  ? const Icon(Icons.check, color: AppColors.primary)
                  : null,
              onTap: () {
                provider.setTipoFiltro('entrada');
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.remove_circle, color: AppColors.danger),
              title: const Text('Salidas'),
              trailing: provider.tipoFiltro == 'salida'
                  ? const Icon(Icons.check, color: AppColors.primary)
                  : null,
              onTap: () {
                provider.setTipoFiltro('salida');
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
