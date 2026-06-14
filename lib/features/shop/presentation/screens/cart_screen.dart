import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/cart_provider.dart';


class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    
    final listaCarrito = ref.watch(cartProvider);

    
    double total = listaCarrito.fold(0, (sum, item) {
      double precio = double.tryParse(item['precio']?.toString() ?? '0') ?? 0;
      int cantidad = item['cantidad'] ?? 1;
      return sum + (precio * cantidad);
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi Carrito de Compras'),
        centerTitle: true,
      ),
      body: listaCarrito.isEmpty
          ? const Center(
              child: Text('Tu carrito está vacío', style: TextStyle(fontSize: 18)),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: listaCarrito.length,
                    itemBuilder: (context, index) {
                      final item = listaCarrito[index];
                      String nombre = item['nombre'] ?? 'Producto';
                      String precio = item['precio']?.toString() ?? '0';
                      int cantidad = item['cantidad'] ?? 1;
                      String imagenUrl = item['imagen'] ?? '';

                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        child: ListTile(
                          leading: SizedBox(
                            width: 50,
                            height: 50,
                            
                            child: imagenUrl.isNotEmpty
                                ? (imagenUrl.startsWith('http')
                                    ? Image.network(imagenUrl, fit: BoxFit.cover)
                                    : Image.asset(imagenUrl, fit: BoxFit.cover))
                                : const Icon(Icons.image, color: Colors.grey),
                          ),
                          title: Text(nombre, style: const TextStyle(fontWeight: FontWeight.bold)),
                          subtitle: Text('S/ $precio x $cantidad'),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.remove_circle_outline, color: Colors.red),
                                onPressed: () {
                                  ref.read(cartProvider.notifier).removerProducto(nombre);
                                },
                              ),
                              Text('$cantidad', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                              IconButton(
                                icon: const Icon(Icons.add_circle_outline, color: Colors.green),
                                onPressed: () {
                                  ref.read(cartProvider.notifier).agregarProducto(item);
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    border: Border(top: BorderSide(color: Colors.grey[300]!)),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Total a pagar:', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                          Text('S/ ${total.toStringAsFixed(2)}', style: const TextStyle(fontSize: 22, color: Colors.green, fontWeight: FontWeight.bold)),
                        ],
                      ),
                      const SizedBox(height: 15),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple, foregroundColor: Colors.white),
                          onPressed: () {
                            
                            ref.read(cartProvider.notifier).limpiarCarrito();
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('¡Compra realizada con éxito!')),
                            );
                            Navigator.pop(context);
                          },
                          child: const Text('Finalizar Pedido', style: TextStyle(fontSize: 18)),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}