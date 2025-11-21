class Validators {
  static String? validarNombre(String? value) {
    if (value == null || value.isEmpty) {
      return 'El nombre es requerido';
    }
    if (value.length < 3) {
      return 'El nombre debe tener al menos 3 caracteres';
    }
    return null;
  }

  static String? validarCantidad(String? value) {
    if (value == null || value.isEmpty) {
      return 'La cantidad es requerida';
    }
    final cantidad = int.tryParse(value);
    if (cantidad == null) {
      return 'Ingrese un número válido';
    }
    if (cantidad < 0) {
      return 'La cantidad no puede ser negativa';
    }
    return null;
  }

  static String? validarPrecio(String? value) {
    if (value == null || value.isEmpty) {
      return 'El precio es requerido';
    }
    final precio = double.tryParse(value);
    if (precio == null) {
      return 'Ingrese un precio válido';
    }
    if (precio < 0) {
      return 'El precio no puede ser negativo';
    }
    return null;
  }

  static String? validarDescripcion(String? value) {
    if (value == null || value.isEmpty) {
      return 'La descripción es requerida';
    }
    return null;
  }

  static String? validarCategoria(String? value) {
    if (value == null || value.isEmpty) {
      return 'La categoría es requerida';
    }
    return null;
  }
}
