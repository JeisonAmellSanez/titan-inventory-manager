import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/movimiento.dart';
import '../utils/colors.dart';

class MovimientoItem extends StatelessWidget {
  final Movimiento movimiento;

  const MovimientoItem({
    super.key,
    required this.movimiento,
  });

  @override
  Widget build(BuildContext context) {
    final isEntrada = movimiento.tipo == 'entrada';
    final color = isEntrada ? AppColors.success : AppColors.danger;
    final icon = isEntrada ? Icons.add_circle : Icons.remove_circle;
    final dateFormat = DateFormat('dd/MM/yyyy HH:mm');
    final fecha = DateTime.parse(movimiento.fecha);

    return Card(
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.1),
          child: Icon(icon, color: color),
        ),
        title: Text(
          movimiento.nombreProducto ?? 'Producto',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(
              dateFormat.format(fecha),
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 2),
            Row(
              children: [
                Text(
                  isEntrada ? 'Entrada' : 'Salida',
                  style: TextStyle(
                    fontSize: 12,
                    color: color,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                if (movimiento.nombreUsuario != null) ...[
                  const Text(' • ', style: TextStyle(fontSize: 12)),
                  Expanded(
                    child: Text(
                      movimiento.nombreUsuario!,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
        trailing: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 6,
          ),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Text(
            '${isEntrada ? "+" : "-"}${movimiento.cantidad}',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ),
      ),
    );
  }
}
