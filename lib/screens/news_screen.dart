import 'package:flutter/material.dart';

class NewsScreen extends StatelessWidget {
  final List<dynamic> noticias;
  final VoidCallback onLogout;

  const NewsScreen({
    super.key,
    required this.noticias,
    required this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    if (noticias.isEmpty) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            "No hay noticias", 
            style: TextStyle(fontSize: 11, color: Colors.white70)
          ),
          const SizedBox(height: 10),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent.withValues(alpha: 0.2),
              foregroundColor: Colors.redAccent,
              minimumSize: const Size(90, 26),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: const BorderSide(color: Colors.redAccent, width: 0.5)
              ),
            ),
            onPressed: onLogout,
            icon: const Icon(Icons.logout, size: 12),
            label: const Text("Salir", style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold)),
          )
        ],
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: ListView.builder(
        padding: const EdgeInsets.only(top: 16, bottom: 20, left: 4, right: 4),
        physics: const BouncingScrollPhysics(),
        itemCount: noticias.length + 1,
        itemBuilder: (context, index) {
          
          if (index == noticias.length) {
            return Padding(
              padding: const EdgeInsets.only(top: 10.0, bottom: 10.0),
              child: Center(
                child: SizedBox(
                  width: 120,
                  height: 28,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.redAccent.withValues(alpha: 0.15),
                      foregroundColor: Colors.redAccent,
                      elevation: 0,
                      padding: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                        side: BorderSide(color: Colors.redAccent.withValues(alpha: 0.5), width: 0.8),
                      ),
                    ),
                    onPressed: onLogout,
                    icon: const Icon(Icons.power_settings_new, size: 12),
                    label: const Text(
                      "Cerrar Sesión", 
                      style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold)
                    ),
                  ),
                ),
              ),
            );
          }

          final noticia = noticias[index];
          final String titulo = noticia['titulo'] ?? 'Sin título';
          final String categoria = noticia['categoria'] ?? 'General';
          final String contenido = noticia['contenido'] ?? 'Sin contenido';
          final String imagenUrl = noticia['imagen'] ?? 'Sin imagen';
          
          return Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.06),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.white10, width: 0.5),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // --- MOSTRAR IMAGEN SI EXISTE ---
                if (imagenUrl != 'Sin imagen' && imagenUrl.trim().isNotEmpty) ...[
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: Image.network(
                      imagenUrl,
                      height: 70, // Altura adecuada para la pantalla circular del reloj
                      width: double.infinity,
                      fit: BoxFit.cover,
                      // Manejo de error si la URL falla o no carga la imagen
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          height: 35,
                          color: Colors.white10,
                          alignment: Alignment.center,
                          child: const Icon(Icons.broken_image, size: 16, color: Colors.white38),
                        );
                      },
                      // Placeholder o indicador mientras carga la imagen
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Container(
                          height: 70,
                          color: Colors.white10,
                          child: const Center(
                            child: SizedBox(
                              width: 12,
                              height: 12,
                              child: CircularProgressIndicator(strokeWidth: 1.5, color: Colors.blueAccent),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 6),
                ],

                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.blueAccent.withValues(alpha: 0.85),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    categoria.toUpperCase(),
                    style: const TextStyle(fontSize: 7, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  titulo,
                  style: const TextStyle(
                    fontSize: 10.5, 
                    fontWeight: FontWeight.w600, 
                    color: Colors.white,
                    height: 1.2
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 5),
                Text(
                  contenido,
                  style: const TextStyle(
                    fontSize: 9,
                    color: Colors.white70,
                    height: 1.2
                  ),
                  maxLines: 4,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}