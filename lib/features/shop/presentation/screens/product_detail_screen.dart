import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/cart_provider.dart';

class ProductDetailScreen extends ConsumerWidget {
  final Map<String, dynamic> producto;

  const ProductDetailScreen({super.key, required this.producto});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    String nombre = producto['nombre'] ?? 'Producto sin nombre';
    String precio = producto['precio']?.toString() ?? '0.0';
    String descripcion = producto['descripcion'] ?? 'Sin descripción';
    String imagenUrl = producto['imagen'] ?? '';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalles del Producto'),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 300,
              color: Colors.grey[200],
              child: imagenUrl.isNotEmpty
                  ? (imagenUrl.startsWith('http')
                      ? Image.network(imagenUrl, fit: BoxFit.cover)
                      : Image.asset(imagenUrl, fit: BoxFit.cover))
                  : const Icon(Icons.image, size: 100, color: Colors.grey),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(nombre, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Text('S/ $precio', style: const TextStyle(fontSize: 24, color: Colors.green, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 20),
                  const Text('Descripción', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Text(descripcion, style: const TextStyle(fontSize: 16, height: 1.5)),
                  const SizedBox(height: 40),
                  
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        
                        ref.read(cartProvider.notifier).agregarProducto(producto);

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('¡$nombre agregado al carrito!')),
                        );
                      },
                      child: const Text('Agregar al Carrito', style: TextStyle(fontSize: 18)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}