# 🏗️ Arquitectura de la Aplicación

## Diagrama de Capas

```
┌─────────────────────────────────────────────────────────┐
│                  PRESENTATION LAYER                     │
│                                                         │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐   │
│  │    Login     │  │  Inventario  │  │ Movimientos  │   │
│  │   Screen     │  │   Screen     │  │   Screen     │   │
│  └──────────────┘  └──────────────┘  └──────────────┘   │
│                                                         │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐   │
│  │Estadísticas  │  │  Producto    │  │  Producto    │   │
│  │   Screen     │  │    Form      │  │   Detalle    │   │
│  └──────────────┘  └──────────────┘  └──────────────┘   │
│                                                         │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐   │
│  │  Producto    │  │  Movimiento  │  │ Estadística  │   │
│  │    Card      │  │    Item      │  │    Card      │   │
│  └──────────────┘  └──────────────┘  └──────────────┘   │
└────────────────────────┬────────────────────────────────┘
                         │
                         ▼
┌─────────────────────────────────────────────────────────┐
│              BUSINESS LOGIC LAYER                       │
│               (State Management)                        │
│                                                         │
│  ┌─────────────────────┐  ┌─────────────────────┐      │
│  │ UsuarioProvider     │  │ ProductoProvider    │      │
│  │                     │  │                     │      │
│  │ - usuarioActual     │  │ - productos[]       │      │
│  │ - isAuthenticated   │  │ - isLoading         │      │
│  │ - rol               │  │ - filtro            │      │
│  │                     │  │                     │      │
│  │ + login()           │  │ + cargarProductos() │      │
│  │ + cerrarSesion()    │  │ + agregarProducto() │      │
│  │ + verificarSesion() │  │ + actualizarProd()  │      │
│  │ + esAdmin()         │  │ + eliminarProd()    │      │
│  │ + esEmpleado()      │  │ + setFiltro()       │      │
│  └─────────────────────┘  └─────────────────────┘      │
│                                                         │
│  ┌─────────────────────┐                               │
│  │ MovimientoProvider  │                               │
│  │                     │                               │
│  │ - movimientos[]     │                               │
│  │ - isLoading         │                               │
│  │ - tipoFiltro        │                               │
│  │                     │                               │
│  │ + cargarMovimientos()                               │
│  │ + registrarMov()    │                               │
│  │ + setTipoFiltro()   │                               │
│  └─────────────────────┘                               │
│                                                         │
│              ChangeNotifier (Provider)                  │
│                    notifyListeners()                    │
└────────────────────────┬────────────────────────────────┘
                         │
                         ▼
┌─────────────────────────────────────────────────────────┐
│                    DATA LAYER                           │
│              (Repository Pattern)                       │
│                                                         │
│              ┌─────────────────────┐                    │
│              │  DatabaseHelper     │                    │
│              │  (Singleton)        │                    │
│              │                     │                    │
│              │ Usuarios:           │                    │
│              │ + insertUsuario()   │                    │
│              │ + getUsuario()      │                    │
│              │ + getUsuarioById()  │                    │
│              │ + updateUsuario()   │                    │
│              │                     │                    │
│              │ Productos:          │                    │
│              │ + insertProducto()  │                    │
│              │ + getProductos()    │                    │
│              │ + getProducto()     │                    │
│              │ + updateProducto()  │                    │
│              │ + deleteProducto()  │                    │
│              │ + buscarProductos() │                    │
│              │                     │                    │
│              │ Movimientos:        │                    │
│              │ + insertMovimiento()│                    │
│              │ + getMovimientos()  │                    │
│              │ + getMovByProd()    │                    │
│              │                     │                    │
│              │ Operaciones:        │                    │
│              │ + registrarMov()    │                    │
│              │ + getEstadisticas() │                    │
│              │ + getCategorias()   │                    │
│              │ + _crearUsuarioAdmin()                   │
│              └─────────────────────┘                    │
└────────────────────────┬────────────────────────────────┘
                         │
                         ▼
┌─────────────────────────────────────────────────────────┐
│              PERSISTENCE LAYER                          │
│                                                         │
│              ┌─────────────────────┐                    │
│              │    SQLite Database  │                    │
│              │   inventario.db     │                    │
│              │   (Version 3)       │                    │
│              │                     │                    │
│              │  ┌───────────────┐ │                     │
│              │  │   usuarios    │ │                     │
│              │  │   (Table)     │ │                     │
│              │  └───────────────┘ │                     │
│              │         │           │                    │
│              │         │ 1:N       │                    │
│              │         ▼           │                    │
│              │  ┌───────────────┐ │                     │
│              │  │  movimientos  │ │                     │
│              │  │   (Table)     │ │                     │
│              │  └───────────────┘ │                     │
│              │         ▲           │                    │
│              │         │ N:1       │                    │
│              │         │           │                    │
│              │  ┌───────────────┐ │                     │
│              │  │   productos   │ │                     │
│              │  │   (Table)     │ │                     │
│              │  └───────────────┘ │                     │
│              │                     │                    │
│              │  + Indices          │                    │
│              │  + Foreign Keys     │                    │
│              │  + Transactions     │                    │
│              │  + Migrations       │                    │
│              └─────────────────────┘                    │
└─────────────────────────────────────────────────────────┘
```

## Flujo de Autenticación

### Login Flow
```
Usuario → LoginScreen → UsuarioProvider.login()
                              ↓
                    DatabaseHelper.getUsuario()
                              ↓
                        Validar credenciales
                              ↓
                    SharedPreferences.setInt(userId)
                              ↓
                        notifyListeners()
                              ↓
                    Navigator → MainScreen
```

### Session Verification Flow
```
App Start → main.dart → AuthWrapper
                            ↓
              UsuarioProvider.verificarSesion()
                            ↓
              SharedPreferences.getInt(userId)
                            ↓
         ┌──────────────────┴──────────────────┐
         │                                     │
    userId == null                       userId != null
         │                                     │
         ▼                                     ▼
   LoginScreen                   DatabaseHelper.getUsuarioById()
                                               ↓
                                     notifyListeners()
                                               ↓
                                         MainScreen
```

## Flujo de Datos

### Lectura de Datos (Query Flow)
```
Usuario → Screen → Provider → DatabaseHelper → SQLite
                                                    │
Usuario ← Screen ← notifyListeners() ← Resultado ←─┘
```

### Escritura de Datos con Usuario (Command Flow)
```
Usuario → Screen → Provider → DatabaseHelper
   (logueado)                      ↓
                            SQLite Transaction
                         (incluye usuario_id)
                                   ↓
                            Transacción Exitosa
                                   ↓
                         Provider.cargarDatos()
                                   ↓
                          notifyListeners()
                                   ↓
                            UI Actualizada
```

## Modelos de Datos

```
┌─────────────────────┐
│      Usuario        │
├─────────────────────┤
│ + id: int?          │
│ + username: String  │
│ + password: String  │
│ + nombre: String    │
│ + rol: String       │
│ + activo: bool      │
│ + fechaCreacion: String│
├─────────────────────┤
│ + toMap()           │
│ + fromMap()         │
│ + esAdmin()         │
│ + esEmpleado()      │
└─────────────────────┘

┌─────────────────────┐
│     Producto        │
├─────────────────────┤
│ + id: int?          │
│ + nombre: String    │
│ + descripcion: String│
│ + cantidad: int     │
│ + precioCompra: double│
│ + precioVenta: double │
│ + categoria: String │
│ + fechaIngreso: String│
├─────────────────────┤
│ + toMap()           │
│ + fromMap()         │
│ + copyWith()        │
│ + gananciaUnitaria  │
│ + gananciaPotencial │
│ + valorTotal        │
└─────────────────────┘

┌─────────────────────┐
│    Movimiento       │
├─────────────────────┤
│ + id: int?          │
│ + idProducto: int   │
│ + tipo: String      │
│ + cantidad: int     │
│ + fecha: String     │
│ + usuarioId: int    │
│ + nombreProducto: String?│
│ + nombreUsuario: String? │
├─────────────────────┤
│ + toMap()           │
│ + fromMap()         │
└─────────────────────┘
```

## Navegación

```
┌────────────────────────────────────────────┐
│             App Start                      │
└───────────────┬────────────────────────────┘
                │
                ▼
┌────────────────────────────────────────────┐
│          AuthWrapper                       │
│    (Verifica sesión automáticamente)       │
└───────┬────────────────────┬───────────────┘
        │                    │
   No logueado           Logueado
        │                    │
        ▼                    ▼
┌─────────────┐    ┌─────────────────────────┐
│ LoginScreen │    │      MainScreen         │
└─────────────┘    │  (BottomNavigationBar)  │
                   └────┬─────────┬──────┬───┘
                        │         │      │
                   ┌────▼──┐ ┌───▼───┐ ┌▼───────┐
                   │Invent.│ │Movim. │ │Estadís.│
                   │Screen │ │Screen │ │Screen  │
                   └───┬───┘ └───────┘ └────────┘
                       │
        ┌──────────────┼──────────────┐
        │              │              │
   ┌────▼────┐  ┌─────▼─────┐  ┌────▼────┐
   │Producto │  │ Producto  │  │ Detalle │
   │  Form   │  │  Detalle  │  │Producto │
   └─────────┘  └───────────┘  └─────────┘
```

## Control de Permisos

```
┌─────────────────────────────────────────┐
│         Usuario Logueado                │
└─────────────┬───────────────────────────┘
              │
              ├─ rol == 'admin' ?
              │
       ┌──────┴──────┐
       │             │
    Sí │             │ No
       ▼             ▼
┌─────────────┐  ┌─────────────┐
│   ADMIN     │  │  EMPLEADO   │
├─────────────┤  ├─────────────┤
│✅ Ver       │  │✅ Ver       │
│✅ Crear     │  │❌ Crear     │
│✅ Editar    │  │❌ Editar    │
│✅ Eliminar  │  │❌ Eliminar  │
│✅ Movimientos│ │✅ Movimientos│
└─────────────┘  └─────────────┘
```

## Patrones de Diseño Utilizados

### 1. Singleton Pattern
- **DatabaseHelper**: Una única instancia compartida
```dart
static final DatabaseHelper instance = DatabaseHelper._init();
```

### 2. Repository Pattern
- **DatabaseHelper** actúa como repositorio
- Abstrae la lógica de acceso a datos
- Proporciona una interfaz limpia al Provider

### 3. Provider Pattern (State Management)
- **ProductoProvider**: Gestiona estado de productos
- **MovimientoProvider**: Gestiona estado de movimientos
- **UsuarioProvider**: Gestiona autenticación y sesión
- Notifica cambios a la UI automáticamente

### 4. Factory Pattern
- Métodos `fromMap()` en modelos
- Construcción de objetos desde datos de BD

### 5. Builder Pattern
- Uso de `copyWith()` para crear copias modificadas

### 6. Observer Pattern
- ChangeNotifier/Provider para notificaciones reactivas
- UI escucha cambios automáticamente

## Ventajas de esta Arquitectura

✅ **Separación de Responsabilidades**
- Cada capa tiene una función específica

✅ **Testeable**
- Capas independientes facilitan testing

✅ **Mantenible**
- Código organizado y fácil de modificar

✅ **Escalable**
- Fácil agregar nuevas funcionalidades

✅ **Reutilizable**
- Componentes pueden usarse en múltiples lugares

✅ **Reactive**
- UI se actualiza automáticamente con cambios de datos

## Principios SOLID Aplicados

- **S**ingle Responsibility: Cada clase tiene una responsabilidad
- **O**pen/Closed: Abierto a extensión, cerrado a modificación
- **L**iskov Substitution: Los modelos pueden sustituirse
- **I**nterface Segregation: Interfaces específicas y pequeñas
- **D**ependency Inversion: Dependencia de abstracciones

---

Esta arquitectura garantiza un código limpio, mantenible y escalable.
