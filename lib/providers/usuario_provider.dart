import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../database/database_helper.dart';
import '../models/usuario.dart';

class UsuarioProvider with ChangeNotifier {
  Usuario? _usuarioActual;
  bool _isLoading = false;

  Usuario? get usuarioActual => _usuarioActual;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _usuarioActual != null;
  bool get esAdmin => _usuarioActual?.esAdmin() ?? false;
  bool get esEmpleado => _usuarioActual?.esEmpleado() ?? false;

  // Verificar si hay sesión guardada al iniciar
  Future<void> verificarSesion() async {
    _isLoading = true;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getInt('usuario_id');

      if (userId != null) {
        final usuario = await DatabaseHelper.instance.getUsuarioById(userId);
        if (usuario != null && usuario.activo) {
          _usuarioActual = usuario;
        } else {
          await cerrarSesion();
        }
      }
    } catch (e) {
      print('Error verificando sesión: $e');
    }

    _isLoading = false;
    notifyListeners();
  }

  // Login
  Future<bool> login(String username, String password) async {
    _isLoading = true;
    notifyListeners();

    try {
      debugPrint('Intentando login con: $username');
      final usuario = await DatabaseHelper.instance.login(username, password);
      
      if (usuario != null) {
        debugPrint('Usuario encontrado: ${usuario.nombre}');
        _usuarioActual = usuario;
        
        // Guardar sesión
        final prefs = await SharedPreferences.getInstance();
        await prefs.setInt('usuario_id', usuario.id!);
        
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        debugPrint('Usuario no encontrado o credenciales incorrectas');
      }
    } catch (e) {
      debugPrint('Error en login: $e');
    }

    _isLoading = false;
    notifyListeners();
    return false;
  }

  // Logout
  Future<void> cerrarSesion() async {
    _usuarioActual = null;
    
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('usuario_id');
    
    notifyListeners();
  }

  // Crear nuevo usuario (solo admin)
  Future<bool> crearUsuario(Usuario usuario) async {
    if (!esAdmin) return false;

    try {
      await DatabaseHelper.instance.insertUsuario(usuario);
      return true;
    } catch (e) {
      print('Error creando usuario: $e');
      return false;
    }
  }

  // Obtener todos los usuarios (solo admin)
  Future<List<Usuario>> obtenerUsuarios() async {
    if (!esAdmin) return [];

    try {
      return await DatabaseHelper.instance.getUsuarios();
    } catch (e) {
      print('Error obteniendo usuarios: $e');
      return [];
    }
  }

  // Actualizar usuario (solo admin)
  Future<bool> actualizarUsuario(Usuario usuario) async {
    if (!esAdmin) return false;

    try {
      await DatabaseHelper.instance.updateUsuario(usuario);
      
      // Si es el usuario actual, actualizar
      if (_usuarioActual?.id == usuario.id) {
        _usuarioActual = usuario;
        notifyListeners();
      }
      
      return true;
    } catch (e) {
      print('Error actualizando usuario: $e');
      return false;
    }
  }
}
