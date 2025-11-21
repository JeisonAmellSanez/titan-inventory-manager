# 📱 Aplicación de Gestión de Inventarios - Titan Manager

Aplicación móvil completa para gestionar inventarios de productos con Flutter y SQLite.

## ✨ Características Principales

### 🔐 Autenticación y Seguridad
- ✅ Sistema de login con usuario y contraseña
- ✅ Roles de usuario: Administrador y Empleado
- ✅ Persistencia de sesión
- ✅ Control de permisos por rol
- ✅ Usuario admin creado automáticamente

### 📦 Gestión de Productos
- ✅ CRUD completo de productos (solo admin)
- ✅ Precio de compra y precio de venta separados
- ✅ Cálculo automático de ganancias
- ✅ Control de entradas y salidas de inventario
- ✅ Búsqueda y filtrado de productos
- ✅ Registro del usuario que realiza cada movimiento

### 💰 Análisis de Rentabilidad
- ✅ Ganancia unitaria por producto
- ✅ Ganancia potencial del stock
- ✅ Ganancias realizadas totales (ventas)
- ✅ Dashboard con métricas financieras

### 📊 Reportes y Estadísticas
- ✅ Historial completo de movimientos
- ✅ Estadísticas en tiempo real
- ✅ Alertas de stock bajo
- ✅ Valor total del inventario

### 🎨 Interfaz
- ✅ Logo personalizado "Titan Manager"
- ✅ Material Design 3
- ✅ Interfaz moderna y responsive
- ✅ Base de datos local con SQLite

## 🔐 Credenciales por Defecto

**Usuario Administrador:**
- Usuario: `admin`
- Contraseña: `admin123`

## 🏗️ Arquitectura

- **Patrón de diseño**: Provider + Repository Pattern
- **Base de datos**: SQLite (versión 3)
- **Gestión de estado**: Provider
- **Autenticación**: Local con SQLite
- **Sesiones**: SharedPreferences
- **Estructura**: Clean Architecture con separación por capas

## 📁 Estructura del Proyecto

```
lib/
├── main.dart                          # Punto de entrada + AuthWrapper
├── models/                            # Modelos de datos
│   ├── producto.dart                  # Con precio_compra y precio_venta
│   ├── movimiento.dart                # Con usuario_id
│   └── usuario.dart                   # Nuevo: modelo de usuario
├── database/                          # Capa de persistencia
│   └── database_helper.dart           # 3 tablas + migraciones
├── providers/                         # Gestión de estado
│   ├── producto_provider.dart
│   ├── movimiento_provider.dart
│   └── usuario_provider.dart          # Nuevo: autenticación
├── screens/                           # Pantallas
│   ├── login_screen.dart              # Nuevo: pantalla de login
│   ├── inventario_screen.dart
│   ├── producto_form_screen.dart      # Con 2 campos de precio
│   ├── producto_detalle_screen.dart   # Con cálculo de ganancias
│   ├── movimientos_screen.dart        # Muestra usuario
│   └── estadisticas_screen.dart       # Con ganancias realizadas
├── widgets/                           # Widgets reutilizables
│   ├── producto_card.dart             # Muestra ganancia unitaria
│   ├── movimiento_item.dart           # Muestra nombre de usuario
│   └── estadistica_card.dart
└── utils/                            # Utilidades
    ├── colors.dart
    └── validators.dart
```

## 🚀 Instalación y Ejecución

### Requisitos previos

- Flutter SDK (>=3.0.0)
- Dart SDK
- Android Studio / VS Code
- Emulador o dispositivo físico

### Pasos para ejecutar

1. **Instalar dependencias**:
```bash
flutter pub get
```

2. **Verificar dispositivos disponibles**:
```bash
flutter devices
```

3. **Ejecutar en modo debug**:
```bash
flutter run
```

4. **Ejecutar en modo release**:
```bash
flutter run --release
```

## 📦 Generar APK/IPA

### Android APK:
```bash
flutter build apk --release
```

El APK se generará en: `build/app/outputs/flutter-apk/app-release.apk`

### Android App Bundle:
```bash
flutter build appbundle --release
```

### iOS:
```bash
flutter build ios --release
```

## 🗄️ Base de Datos SQLite (Versión 3)

### Tablas

**usuarios**
- id (INTEGER PRIMARY KEY)
- username (TEXT UNIQUE)
- password (TEXT)
- nombre (TEXT)
- rol (TEXT: 'admin' | 'empleado')
- activo (INTEGER: 1=activo, 0=inactivo)
- fecha_creacion (TEXT)

**productos**
- id (INTEGER PRIMARY KEY)
- nombre (TEXT)
- descripcion (TEXT)
- cantidad (INTEGER)
- **precio_compra** (REAL) - Precio de compra
- **precio_venta** (REAL) - Precio de venta
- categoria (TEXT)
- fecha_ingreso (TEXT)

**movimientos**
- id (INTEGER PRIMARY KEY)
- id_producto (INTEGER FK → productos)
- tipo (TEXT: 'entrada' | 'salida')
- cantidad (INTEGER)
- fecha (TEXT)
- **usuario_id** (INTEGER FK → usuarios)

### Cálculos de Ganancias

```dart
// Ganancia Unitaria
ganancia = precio_venta - precio_compra

// Ganancia Potencial (si se vende todo el stock)
ganancia_potencial = ganancia_unitaria * cantidad

// Ganancias Realizadas (total de todas las ventas)
SELECT SUM(m.cantidad * (p.precio_venta - p.precio_compra))
FROM movimientos m
INNER JOIN productos p ON m.id_producto = p.id
WHERE m.tipo = 'salida'
```

## 🎨 Características de la UI

### Pantalla de Login
- Formulario de autenticación
- Validación de credenciales
- Muestra credenciales por defecto
- Persistencia de sesión

### Pantalla de Inventario
- Lista de productos con precio de venta y ganancia unitaria
- Búsqueda en tiempo real
- Filtros por categoría
- Indicadores visuales de stock (colores)
- FAB para agregar productos (solo admin)
- Botones de editar/eliminar (solo admin)

### Formulario de Producto
- Validación de campos
- **Dos campos de precio**: compra y venta
- Selector de categoría
- Formato de precios
- Guardado automático

### Detalle de Producto
- Información completa
- Muestra precio de compra, precio de venta
- **Ganancia Unitaria** y **Ganancia Potencial**
- Registro de entradas/salidas
- Historial de movimientos con nombre de usuario
- Actualización en tiempo real

### Movimientos
- Lista completa de transacciones
- **Muestra nombre del usuario** que realizó cada movimiento
- Filtros por tipo (entrada/salida)
- Información detallada con fecha/hora
- Indicadores visuales

### Estadísticas
- Total de productos en stock
- Valor total del inventario
- **Ganancias Realizadas** (nuevo)
- Alertas de stock bajo
- Productos críticos

## 🔧 Dependencias

```yaml
dependencies:
  flutter:
    sdk: flutter
  sqflite: ^2.3.0              # Base de datos SQLite
  path: ^1.8.3                 # Manejo de rutas
  provider: ^6.1.1             # Gestión de estado
  intl: ^0.18.1                # Internacionalización y formatos
  shared_preferences: ^2.5.3   # Persistencia de sesión
```

## 📱 Funcionalidades Implementadas

### Autenticación
- ✅ Sistema de login con usuario y contraseña
- ✅ Roles: Admin y Empleado
- ✅ Persistencia de sesión con SharedPreferences
- ✅ Logout con confirmación
- ✅ Usuario admin creado automáticamente (admin/admin123)

### Gestión de Productos
- ✅ Crear nuevo producto con precio de compra y venta (solo admin)
- ✅ Editar producto existente (solo admin)
- ✅ Eliminar producto con confirmación (solo admin)
- ✅ Ver detalle completo con cálculo de ganancias
- ✅ Búsqueda y filtrado

### Control de Inventario
- ✅ Registrar entradas de stock (cualquier usuario logueado)
- ✅ Registrar salidas de stock (cualquier usuario logueado)
- ✅ Registro automático del usuario que realizó el movimiento
- ✅ Validación de stock disponible
- ✅ Actualización automática de cantidades
- ✅ Historial completo de movimientos con usuario

### Análisis de Ganancias
- ✅ Cálculo de ganancia unitaria (precio_venta - precio_compra)
- ✅ Ganancia potencial del stock actual
- ✅ Ganancias realizadas totales de todas las ventas
- ✅ Visualización en dashboard de estadísticas

### Estadísticas
- ✅ Total de productos en inventario
- ✅ Valor total del inventario
- ✅ Ganancias realizadas totales
- ✅ Productos con stock bajo (<10)
- ✅ Conteo de productos por categoría

## 🎯 Próximas Mejoras (Opcionales)

- [ ] Crear más usuarios con diferentes roles
- [ ] Exportar reportes a PDF/Excel con ganancias mensuales
- [ ] Gráficos de análisis de ventas y rentabilidad
- [ ] Sincronización en la nube (Firebase)
- [ ] Escaneo de códigos de barras
- [ ] Notificaciones push para stock bajo
- [ ] Historial de cambios de precios
- [ ] Modo oscuro

## 🧪 Pruebas

Para ejecutar las pruebas:

```bash
flutter test
```

## 📖 Uso de la Aplicación

1. **Agregar Producto**: Toca el botón flotante "+" en la pantalla de inventario
2. **Ver Detalle**: Toca cualquier producto de la lista
3. **Registrar Entrada**: En el detalle, usa el botón "Entrada"
4. **Registrar Salida**: En el detalle, usa el botón "Salida"
5. **Editar**: Toca el ícono de editar en la tarjeta del producto
6. **Eliminar**: Toca el ícono de eliminar (se pedirá confirmación)
7. **Filtrar**: Usa el ícono de filtro en la barra superior
8. **Buscar**: Escribe en el campo de búsqueda

## 👨‍💻 Desarrollo

Este proyecto fue desarrollado como parte de un Trabajo Colaborativo Contextualizado (TCC) para la asignatura de Desarrollo de Aplicaciones Móviles.

### Tecnologías utilizadas:
- Flutter 3.x
- Dart
- SQLite
- Provider (State Management)

## 📄 Licencia

Este proyecto es de código abierto y está disponible bajo la licencia MIT.

---

**Desarrollado con ❤️ usando Flutter**
