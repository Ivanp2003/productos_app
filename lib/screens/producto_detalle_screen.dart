import 'package:flutter/material.dart';
import '../models/producto.dart';

class ProductoDetalleScreen extends StatefulWidget {
  final Producto producto;

  const ProductoDetalleScreen({super.key, required this.producto});

  @override
  State<ProductoDetalleScreen> createState() => _ProductoDetalleScreenState();
}

class _ProductoDetalleScreenState extends State<ProductoDetalleScreen> {
  bool esFavorito = false;

  // Método auxiliar para obtener el icono según la propiedad imagenUrl
  Widget _buildImagenProducto(String imagenUrl, BuildContext context) {
    IconData iconData;
    switch (imagenUrl) {
      case 'laptop':
        iconData = Icons.laptop;
        break;
      case 'headphones':
        iconData = Icons.headphones;
        break;
      case 'watch':
        iconData = Icons.watch;
        break;
      case 'camera':
        iconData = Icons.camera_alt;
        break;
      case 'keyboard':
        iconData = Icons.keyboard;
        break;
      case 'mouse':
        iconData = Icons.mouse;
        break;
      default:
        iconData = Icons.shopping_bag;
    }

    return Container(
      width: double.infinity,
      height: 350, // Alto entre 300-400px
      color: Colors.grey[200],
      child: Icon(
        iconData,
        size: 150,
        color: Colors.grey[600],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // CORRECCIÓN: Parseamos el String 'id' a entero de manera segura. 
    // Si no se puede, por defecto da 0 para evitar errores.
    final idNumerico = int.tryParse(widget.producto.id) ?? 0;
    final tieneDescuento = idNumerico % 2 == 0; 

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- PARTE SUPERIOR: Stack sobre la imagen ---
              Stack(
                children: [
                  // Imagen/Icono grande del producto
                  _buildImagenProducto(widget.producto.imagenUrl, context),

                  // Botón de "Volver atrás" (Esquina superior izquierda)
                  Positioned(
                    top: 16,
                    left: 16,
                    child: CircleAvatar(
                      backgroundColor: Colors.white.withOpacity(0.9),
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.black),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),
                  ),

                  // Badge de descuento (CORREGIDO: vertical en lugar de py)
                  if (tieneDescuento)
                    Positioned(
                      top: 76,
                      left: 16,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text(
                          '-20% OFF',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),

                  // Ícono de corazón / Favorito (Esquina superior derecha)
                  Positioned(
                    top: 16,
                    right: 16,
                    child: CircleAvatar(
                      backgroundColor: Colors.white.withOpacity(0.9),
                      child: IconButton(
                        icon: Icon(
                          esFavorito ? Icons.favorite : Icons.favorite_border,
                          color: esFavorito ? Colors.red : Colors.black,
                        ),
                        onPressed: () {
                          setState(() {
                            esFavorito = !esFavorito;
                          });
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(esFavorito 
                                ? 'Añadido a favoritos' 
                                : 'Eliminado de favoritos'),
                              duration: const Duration(seconds: 1),
                            ),
                          );
                        },
                      ),
                    ),
                  ),

                  // Botón flotante "Agregar al carrito" (Esquina inferior derecha)
                  Positioned(
                    bottom: 16,
                    right: 16,
                    child: FloatingActionButton(
                      heroTag: 'btn_carrito_${widget.producto.id}',
                      backgroundColor: Colors.blue,
                      child: const Icon(Icons.add_shopping_cart, color: Colors.white),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('${widget.producto.nombre} agregado al carrito'),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),

              // --- DEBAJO DE LA IMAGEN: Información en Column ---
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Nombre del producto
                    Text(
                      widget.producto.nombre,
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),

                    // Precio
                    Text(
                      '\$${widget.producto.precio.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                        color: Colors.green,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Título de descripción
                    const Text(
                      'Descripción',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),

                    // Descripción detallada
                    Text(
                      widget.producto.descripcion,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[700],
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 40),

                    // Botón de compra adicional
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Procesando compra inmediata...'),
                            ),
                          );
                        },
                        child: const Text(
                          'Comprar Ahora',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}