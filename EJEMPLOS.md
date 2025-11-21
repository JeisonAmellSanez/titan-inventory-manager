# 📝 Ejemplos de Uso - API del Proyecto

## DatabaseHelper - Operaciones de Base de Datos

### Obtener la instancia
```dart
final db = DatabaseHelper.instance;
```

### Operaciones con Productos

#### Insertar un producto
```dart
final producto = Producto(
  nombre: 'Laptop HP',
  descripcion: 'Laptop HP 15.6" Core i5',
  cantidad: 10,
  precio: 15999.99,
  categoria: 'Electrónica',
  fechaIngreso: DateTime.now().toIso8601String(),
);

final id = await DatabaseHelper.instance.insertProducto(producto);
print('Producto insertado con ID: $id');
```

#### Obtener todos los productos
```dart
final productos = await DatabaseHelper.instance.getProductos();
for (var producto in productos) {
  print('${producto.nombre}: ${producto.cantidad} unidades');
}
```

#### Obtener un producto por ID
```dart
final producto = await DatabaseHelper.instance.getProducto(1);
if (producto != null) {
  print('Producto encontrado: ${producto.nombre}');
}
```

#### Actualizar un producto
```dart
final productoActualizado = producto.copyWith(
  cantidad: 15,
  precio: 14999.99,
);

await DatabaseHelper.instance.updateProducto(productoActualizado);
```

#### Eliminar un producto
```dart
await DatabaseHelper.instance.deleteProducto(1);
```

#### Buscar productos
```dart
final resultados = await DatabaseHelper.instance.buscarProductos('laptop');
print('Encontrados: ${resultados.length} productos');
```

#### Obtener productos por categoría
```dart
final electronicos = await DatabaseHelper.instance
    .getProductosPorCategoria('Electrónica');
```

### Operaciones con Movimientos

#### Insertar un movimiento
```dart
final movimiento = Movimiento(
  idProducto: 1,
  tipo: 'entrada',
  cantidad: 5,
  fecha: DateTime.now().toIso8601String(),
);

await DatabaseHelper.instance.insertMovimiento(movimiento);
```

#### Obtener todos los movimientos
```dart
final movimientos = await DatabaseHelper.instance.getMovimientos();
for (var mov in movimientos) {
  print('${mov.nombreProducto}: ${mov.tipo} de ${mov.cantidad}');
}
```

#### Obtener movimientos de un producto
```dart
final movimientos = await DatabaseHelper.instance
    .getMovimientosByProducto(1);
```

#### Registrar movimiento (con transacción)
```dart
// Registra el movimiento Y actualiza el stock automáticamente
await DatabaseHelper.instance.registrarMovimiento(
  1,        // ID del producto
  'entrada', // tipo: 'entrada' o 'salida'
  10,       // cantidad
);
```

### Estadísticas

#### Obtener estadísticas generales
```dart
final stats = await DatabaseHelper.instance.getEstadisticas();

print('Total productos: ${stats['totalProductos']}');
print('Valor total: \$${stats['valorTotal']}');
print('Stock bajo: ${stats['productosBajoStock']}');
print('Total registros: ${stats['totalRegistros']}');
```

#### Obtener categorías
```dart
final categorias = await DatabaseHelper.instance.getCategorias();
print('Categorías: ${categorias.join(", ")}');
```

---

## ProductoProvider - Gestión de Estado

### Uso en Widgets

#### Cargar productos
```dart
@override
void initState() {
  super.initState();
  WidgetsBinding.instance.addPostFrameCallback((_) {
    context.read<ProductoProvider>().cargarProductos();
  });
}
```

#### Escuchar cambios (Consumer)
```dart
Consumer<ProductoProvider>(
  builder: (context, provider, child) {
    if (provider.isLoading) {
      return CircularProgressIndicator();
    }
    
    return ListView.builder(
      itemCount: provider.productos.length,
      itemBuilder: (context, index) {
        final producto = provider.productos[index];
        return Text(producto.nombre);
      },
    );
  },
)
```

#### Agregar producto
```dart
final nuevoProducto = Producto(
  nombre: 'Mouse Logitech',
  descripcion: 'Mouse inalámbrico',
  cantidad: 50,
  precio: 299.99,
  categoria: 'Electrónica',
  fechaIngreso: DateTime.now().toIso8601String(),
);

await context.read<ProductoProvider>().agregarProducto(nuevoProducto);
```

#### Actualizar producto
```dart
final productoEditado = producto.copyWith(cantidad: 25);
await context.read<ProductoProvider>().actualizarProducto(productoEditado);
```

#### Eliminar producto
```dart
await context.read<ProductoProvider>().eliminarProducto(producto.id!);
```

#### Aplicar filtro de búsqueda
```dart
context.read<ProductoProvider>().setFiltro('laptop');
```

#### Filtrar por categoría
```dart
context.read<ProductoProvider>().setCategoriaFiltro('Electrónica');
```

#### Obtener productos con stock bajo
```dart
final provider = context.read<ProductoProvider>();
final bajoStock = provider.getProductosBajoStock();
```

#### Calcular valor total del inventario
```dart
final provider = context.read<ProductoProvider>();
final valorTotal = provider.valorTotalInventario;
print('Valor total: \$${valorTotal}');
```

---

## MovimientoProvider - Gestión de Movimientos

### Cargar movimientos
```dart
@override
void initState() {
  super.initState();
  WidgetsBinding.instance.addPostFrameCallback((_) {
    context.read<MovimientoProvider>().cargarMovimientos();
  });
}
```

### Registrar movimiento
```dart
await context.read<MovimientoProvider>().registrarMovimiento(
  1,        // ID del producto
  'salida',  // tipo
  5,        // cantidad
);

// Recargar productos para ver el stock actualizado
await context.read<ProductoProvider>().cargarProductos();
```

### Obtener movimientos de un producto
```dart
final movimientos = await context
    .read<MovimientoProvider>()
    .getMovimientosPorProducto(producto.id!);
```

### Filtrar por tipo
```dart
// Mostrar solo entradas
context.read<MovimientoProvider>().setTipoFiltro('entrada');

// Mostrar solo salidas
context.read<MovimientoProvider>().setTipoFiltro('salida');

// Mostrar todos
context.read<MovimientoProvider>().setTipoFiltro('Todos');
```

### Estadísticas de movimientos
```dart
final provider = context.read<MovimientoProvider>();
final totalEntradas = provider.totalEntradas;
final totalSalidas = provider.totalSalidas;

print('Total entradas: $totalEntradas');
print('Total salidas: $totalSalidas');
```

---

## Modelos - Ejemplos de Uso

### Producto

#### Crear un producto
```dart
final producto = Producto(
  nombre: 'Teclado Mecánico',
  descripcion: 'Teclado gaming RGB',
  cantidad: 15,
  precio: 1299.99,
  categoria: 'Electrónica',
  fechaIngreso: DateTime.now().toIso8601String(),
);
```

#### Copiar con modificaciones
```dart
final productoActualizado = producto.copyWith(
  cantidad: 20,
  precio: 1199.99,
);
```

#### Calcular valor total
```dart
final valorTotal = producto.valorTotal; // cantidad * precio
print('Valor en inventario: \$${valorTotal}');
```

#### Convertir a Map (para BD)
```dart
final map = producto.toMap();
```

#### Crear desde Map (desde BD)
```dart
final producto = Producto.fromMap(map);
```

### Movimiento

#### Crear un movimiento
```dart
final movimiento = Movimiento(
  idProducto: 1,
  tipo: 'entrada',
  cantidad: 10,
  fecha: DateTime.now().toIso8601String(),
);
```

---

## Validadores - Ejemplos

### Uso en formularios

```dart
TextFormField(
  controller: nombreController,
  decoration: InputDecoration(labelText: 'Nombre'),
  validator: Validators.validarNombre,
)

TextFormField(
  controller: cantidadController,
  decoration: InputDecoration(labelText: 'Cantidad'),
  keyboardType: TextInputType.number,
  validator: Validators.validarCantidad,
)

TextFormField(
  controller: precioController,
  decoration: InputDecoration(labelText: 'Precio'),
  keyboardType: TextInputType.numberWithOptions(decimal: true),
  validator: Validators.validarPrecio,
)
```

---

## Colores - Uso

### Obtener color según stock
```dart
final stockColor = AppColors.getStockColor(producto.cantidad);

Container(
  color: stockColor,
  child: Text('Stock: ${producto.cantidad}'),
)
```

### Usar colores predefinidos
```dart
// Colores principales
AppColors.primary       // Azul índigo
AppColors.accent        // Rosa
AppColors.success       // Verde
AppColors.warning       // Naranja
AppColors.danger        // Rojo
AppColors.info          // Azul claro

// Colores de texto
AppColors.textPrimary   // Negro
AppColors.textSecondary // Gris

// Colores de fondo
AppColors.background    // Gris claro
AppColors.cardBackground // Blanco
```

---

## Widgets Personalizados

### ProductoCard
```dart
ProductoCard(
  producto: producto,
)
```

### MovimientoItem
```dart
MovimientoItem(
  movimiento: movimiento,
)
```

### EstadisticaCard
```dart
EstadisticaCard(
  titulo: 'Total Productos',
  valor: '150',
  icon: Icons.inventory_2,
  color: AppColors.primary,
)
```

---

## Navegación entre Pantallas

### Ir a formulario de producto
```dart
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => ProductoFormScreen(),
  ),
);
```

### Ir a editar producto
```dart
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => ProductoFormScreen(producto: producto),
  ),
);
```

### Ir a detalle de producto
```dart
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => ProductoDetalleScreen(producto: producto),
  ),
);
```

---

## Mostrar Mensajes (SnackBar)

### Mensaje de éxito
```dart
ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(
    content: Text('Producto guardado correctamente'),
    backgroundColor: AppColors.success,
  ),
);
```

### Mensaje de error
```dart
ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(
    content: Text('Error al guardar el producto'),
    backgroundColor: AppColors.danger,
  ),
);
```

---

## Diálogos

### Confirmación de eliminación
```dart
showDialog(
  context: context,
  builder: (context) => AlertDialog(
    title: Text('Confirmar eliminación'),
    content: Text('¿Desea eliminar este producto?'),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: Text('Cancelar'),
      ),
      TextButton(
        onPressed: () {
          // Eliminar producto
          Navigator.pop(context);
        },
        child: Text(
          'Eliminar',
          style: TextStyle(color: AppColors.danger),
        ),
      ),
    ],
  ),
);
```

### Input de cantidad
```dart
final cantidadController = TextEditingController();

showDialog(
  context: context,
  builder: (context) => AlertDialog(
    title: Text('Registrar Entrada'),
    content: TextField(
      controller: cantidadController,
      decoration: InputDecoration(labelText: 'Cantidad'),
      keyboardType: TextInputType.number,
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: Text('Cancelar'),
      ),
      ElevatedButton(
        onPressed: () {
          final cantidad = int.parse(cantidadController.text);
          // Registrar movimiento
          Navigator.pop(context);
        },
        child: Text('Guardar'),
      ),
    ],
  ),
);
```

---

## Formateo de Datos

### Formatear moneda
```dart
import 'package:intl/intl.dart';

final currencyFormat = NumberFormat.currency(symbol: '\$', decimalDigits: 2);
final precioFormateado = currencyFormat.format(producto.precio);
print(precioFormateado); // $1,299.99
```

### Formatear fecha
```dart
import 'package:intl/intl.dart';

final dateFormat = DateFormat('dd/MM/yyyy HH:mm');
final fecha = DateTime.parse(movimiento.fecha);
final fechaFormateada = dateFormat.format(fecha);
print(fechaFormateada); // 19/11/2025 14:30
```

---

¡Con estos ejemplos puedes implementar y extender las funcionalidades de la aplicación!
