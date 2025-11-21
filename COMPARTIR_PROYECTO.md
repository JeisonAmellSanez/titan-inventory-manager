# 📤 Cómo Compartir el Proyecto Titan Manager

## 🎯 Opción Recomendada: GitHub

### Paso 1: Limpiar Archivos Pesados
```powershell
# Ir a la carpeta del proyecto
cd C:\Users\jeiso\Documents\apps\titan

# Limpiar build y cachés (reduce de GB a pocos MB)
flutter clean
```

### Paso 2: Crear Repositorio en GitHub

1. Ve a **https://github.com/new**
2. Nombre: `titan-inventory-manager`
3. Descripción: `Aplicación de gestión de inventarios con Flutter - Sistema de autenticación y análisis de ganancias`
4. **Público** o **Privado** (según prefieras)
5. ❌ **NO** marques "Initialize with README" (ya tienes uno)
6. Click en **"Create repository"**

### Paso 3: Subir el Código

```powershell
# Inicializar git (si no está inicializado)
git init

# Agregar todos los archivos (el .gitignore ya excluye archivos pesados)
git add .

# Hacer commit
git commit -m "Proyecto completo Titan Manager v3.0 - Auth + Ganancias"

# Conectar con tu repositorio (reemplaza TU_USUARIO con tu usuario de GitHub)
git remote add origin https://github.com/TU_USUARIO/titan-inventory-manager.git

# Subir el código
git branch -M main
git push -u origin main
```

---

## 📦 Opción 2: Archivo ZIP Comprimido

### Para compartir por Drive, OneDrive, etc.

```powershell
# Limpiar primero
flutter clean

# Luego comprimir la carpeta manualmente:
# Clic derecho en la carpeta "titan" → Enviar a → Carpeta comprimida
```

**Tamaño aproximado después de `flutter clean`:**
- Con build: ~500 MB - 1.5 GB ❌
- Sin build: ~5-15 MB ✅

---

## 🚫 Archivos que NO Debes Compartir

El archivo `.gitignore` ya excluye automáticamente:

```
/build/                    # ← Esto pesa más (500MB+)
/android/app/debug         # Archivos compilados
/android/app/profile
/android/app/release
/.dart_tool/               # Caché de Dart
/.pub-cache/               # Paquetes descargados
**/ios/**/Pods/           # Dependencias iOS
*.apk                      # APKs generados
*.aab                      # App Bundles
```

---

## ✅ Archivos Importantes que SÍ Incluir

```
✅ lib/                    # Todo el código fuente
✅ assets/                 # Logo e imágenes
✅ pubspec.yaml           # Dependencias
✅ README.md              # Documentación
✅ RESUMEN_FINAL.md       # Resumen del proyecto
✅ ARQUITECTURA.md        # Diagramas
✅ .gitignore             # Configuración Git
```

---

## 🔄 Si Otra Persona Descarga el Proyecto

```powershell
# 1. Clonar el repositorio
git clone https://github.com/TU_USUARIO/titan-inventory-manager.git
cd titan-inventory-manager

# 2. Instalar dependencias
flutter pub get

# 3. Ejecutar
flutter run
```

Todo se descargará automáticamente (dependencias, SDKs, etc.)

---

## 📊 Comparación de Tamaños

| Método | Tamaño | Velocidad | Profesional |
|--------|--------|-----------|-------------|
| **Con /build/** | ~1.5 GB ❌ | Lento | No |
| **flutter clean + ZIP** | ~10 MB ✅ | Rápido | Sí |
| **GitHub** | ~10 MB ✅ | Instantáneo | ⭐ Muy profesional |

---

## 💡 Recomendación Final

### Para compartir con profesor/compañeros:

**🏆 Mejor opción: GitHub**
- Más profesional
- Fácil de clonar
- Muestra tu conocimiento de Git
- No pesa nada
- Puedes poner el link en tu CV

### Para respaldo personal:

**Opción alternativa: ZIP + Google Drive**
- Pero siempre ejecuta `flutter clean` primero

---

## 📝 Mensaje de Ejemplo para Compartir

**Para GitHub:**
```
Repositorio: https://github.com/TU_USUARIO/titan-inventory-manager

Para ejecutar:
1. git clone https://github.com/TU_USUARIO/titan-inventory-manager.git
2. cd titan-inventory-manager
3. flutter pub get
4. flutter run

Credenciales: admin / admin123
```

**Para ZIP:**
```
Proyecto: Titan Manager v3.0
1. Descomprimir el archivo
2. Abrir terminal en la carpeta
3. flutter pub get
4. flutter run

Credenciales: admin / admin123
```

---

## ⚠️ Importante Antes de Subir a GitHub Público

Si vas a hacer el repo **público**, asegúrate de:

1. ❌ No incluir contraseñas reales
2. ❌ No incluir claves API privadas
3. ✅ El usuario admin/admin123 está OK (es de prueba)
4. ✅ La documentación está completa

---

**¿Qué prefieres que hagamos ahora?**
- A) Te ayudo a subir el proyecto a GitHub
- B) Solo ejecuto `flutter clean` para comprimir
- C) Ambas opciones
