# 🚀 Guía Rápida - Gestión de Inventarios

## Pasos para ejecutar el proyecto

### 1. Verificar instalación de Flutter
```bash
flutter doctor
```

### 2. Instalar dependencias (Ya ejecutado)
```bash
flutter pub get
```

### 3. Listar dispositivos disponibles
```bash
flutter devices
```

### 4. Ejecutar la aplicación
```bash
# En modo debug
flutter run

# En modo release (más rápido)
flutter run --release

# En un dispositivo específico
flutter run -d <device-id>
```

## 📂 Archivos Principales Creados

### Modelos (models/)
- ✅ `producto.dart` - Modelo de datos para productos
- ✅ `movimiento.dart` - Modelo para movimientos de inventario

### Base de Datos (database/)
- ✅ `database_helper.dart` - Helper de SQLite con todas las operaciones

### Providers (providers/)
- ✅ `producto_provider.dart` - Gestión de estado para productos
- ✅ `movimiento_provider.dart` - Gestión de estado para movimientos

### Pantallas (screens/)
- ✅ `inventario_screen.dart` - Lista de productos
- ✅ `producto_form_screen.dart` - Formulario crear/editar
- ✅ `producto_detalle_screen.dart` - Detalle y movimientos
- ✅ `movimientos_screen.dart` - Historial de movimientos
- ✅ `estadisticas_screen.dart` - Dashboard de estadísticas

### Widgets (widgets/)
- ✅ `producto_card.dart` - Tarjeta de producto
- ✅ `movimiento_item.dart` - Item de movimiento
- ✅ `estadistica_card.dart` - Tarjeta de estadística

### Utilidades (utils/)
- ✅ `colors.dart` - Paleta de colores
- ✅ `validators.dart` - Validadores de formularios

### Configuración
- ✅ `main.dart` - Punto de entrada y configuración
- ✅ `pubspec.yaml` - Dependencias
- ✅ `README.md` - Documentación completa

## 🎨 Estructura de la Base de Datos

### Tabla: productos
```sql
CREATE TABLE productos (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  nombre TEXT NOT NULL,
  descripcion TEXT,
  cantidad INTEGER NOT NULL DEFAULT 0,
  precio REAL NOT NULL,
  categoria TEXT DEFAULT 'General',
  fecha_ingreso TEXT NOT NULL
);
```

### Tabla: movimientos
```sql
CREATE TABLE movimientos (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  id_producto INTEGER NOT NULL,
  tipo TEXT NOT NULL CHECK(tipo IN ('entrada', 'salida')),
  cantidad INTEGER NOT NULL,
  fecha TEXT NOT NULL,
  FOREIGN KEY (id_producto) REFERENCES productos(id) ON DELETE CASCADE
);
```

## 🎯 Funcionalidades Implementadas

### ✅ CRUD Productos
- Crear nuevo producto con validación
- Leer/listar todos los productos
- Actualizar producto existente
- Eliminar producto (con confirmación)

### ✅ Control de Inventario
- Registrar entradas de stock
- Registrar salidas de stock
- Validación de stock disponible
- Actualización automática de cantidades

### ✅ Búsqueda y Filtros
- Búsqueda por nombre/descripción
- Filtro por categoría
- Actualización en tiempo real

### ✅ Historial
- Lista completa de movimientos
- Información detallada (producto, tipo, cantidad, fecha)
- Filtros por tipo (entrada/salida)

### ✅ Estadísticas
- Total de productos en stock
- Valor total del inventario
- Productos con stock bajo (<10)
- Total de registros

## 📱 Navegación de la App

La aplicación tiene 3 pestañas principales:

1. **Inventario** 📦
   - Lista de productos
   - Búsqueda
   - Filtros por categoría
   - Botón flotante para agregar

2. **Movimientos** 🔄
   - Historial completo
   - Filtros por tipo
   - Información detallada

3. **Estadísticas** 📊
   - Métricas clave
   - Productos con stock bajo
   - Resumen general

## 🔧 Comandos Útiles

```bash
# Analizar el código
flutter analyze

# Ver dispositivos disponibles
flutter devices

# Limpiar build
flutter clean

# Reinstalar dependencias
flutter pub get

# Ver versión de Flutter
flutter --version

# Ejecutar tests
flutter test

# Generar APK
flutter build apk --release

# Ver logs
flutter logs
```

## 🎨 Categorías Predefinidas

- General
- Electrónica
- Alimentos
- Ropa
- Herramientas
- Oficina
- Hogar
- Deportes

## 🚦 Indicadores de Stock

- 🟢 Verde: >= 20 unidades (Stock Alto)
- 🟡 Amarillo: 10-19 unidades (Stock Medio)
- 🔴 Rojo: < 10 unidades (Stock Bajo)

## 💡 Tips de Uso

1. **Agregar el primer producto**: Toca el botón "+" flotante
2. **Ver detalles completos**: Toca cualquier producto de la lista
3. **Registrar movimientos**: En el detalle, usa los botones "Entrada" o "Salida"
4. **Buscar productos**: Escribe en el campo de búsqueda en la parte superior
5. **Filtrar por categoría**: Toca el ícono de filtro en el AppBar
6. **Actualizar estadísticas**: Usa el botón de refrescar o desliza hacia abajo

## 🐛 Solución de Problemas

### Error: "No devices found"
```bash
# Verifica que tengas un emulador o dispositivo conectado
flutter devices
```

### Error de dependencias
```bash
flutter clean
flutter pub get
```

### Error de SQLite
- La base de datos se crea automáticamente en la primera ejecución
- Se guarda en el directorio de datos de la app

## 📞 Características Técnicas

- **Arquitectura**: Provider + Repository Pattern
- **Base de datos**: SQLite local
- **Gestión de estado**: Provider
- **UI**: Material Design 3
- **Responsive**: Adaptable a diferentes tamaños de pantalla
- **Performance**: Optimizado con índices en BD

---

## ✨ ¡Listo para usar!

El proyecto está completamente configurado y listo para ejecutar. Solo necesitas:

1. Conectar un dispositivo o iniciar un emulador
2. Ejecutar `flutter run`
3. ¡Disfrutar de la app! 🎉
