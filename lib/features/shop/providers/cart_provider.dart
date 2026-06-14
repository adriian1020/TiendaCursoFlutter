import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

// Este notificador controlará la lista de productos agregados al carrito
class CartNotifier extends StateNotifier<List<Map<String, dynamic>>> {
  CartNotifier() : super([]);

  // Función para agregar un producto al carrito
  void agregarProducto(Map<String, dynamic> producto) {
    // Verificamos si el producto ya está en el carrito usando su nombre como ID
    final existe = state.any((item) => item['nombre'] == producto['nombre']);

    if (existe) {
      // Si ya existe, aumentamos su cantidad
      state = [
        for (final item in state)
          if (item['nombre'] == producto['nombre'])
            {...item, 'cantidad': (item['cantidad'] ?? 1) + 1}
          else
            item
      ];
    } else {
      // Si es nuevo, lo agregamos con cantidad inicial de 1
      state = [...state, {...producto, 'cantidad': 1}];
    }
  }

  // Función para reducir cantidad o eliminar un producto
  void removerProducto(String nombre) {
    final productoItem = state.firstWhere((item) => item['nombre'] == nombre);

    if (productoItem['cantidad'] == 1) {
      // Si la cantidad es 1, lo borramos de la lista por completo
      state = state.where((item) => item['nombre'] != nombre).toList();
    } else {
      // Si es mayor a 1, disminuimos la cantidad en 1
      state = [
        for (final item in state)
          if (item['nombre'] == nombre)
            {...item, 'cantidad': item['cantidad'] - 1}
          else
            item
      ];
    }
  }

  // Vaciar el carrito por completo
  void limpiarCarrito() {
    state = [];
  }
}

// Este es el Provider global que usaremos en las pantallas
final cartProvider = StateNotifierProvider<CartNotifier, List<Map<String, dynamic>>>((ref) {
  return CartNotifier();
});