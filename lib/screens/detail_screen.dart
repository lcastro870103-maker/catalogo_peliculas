import 'package:flutter/material.dart';
import '../models/movie_model.dart';

class DetailScreen extends StatelessWidget {
  final Movie movie;

  const DetailScreen({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(movie.titulo), backgroundColor: Colors.red),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: movie.imagen.isNotEmpty && movie.imagen.startsWith('http')
                  ? Image.network(movie.imagen, height: 250, fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => const Icon(Icons.broken_image, size: 100))
                  : const Icon(Icons.movie, size: 100),
            ),
            const SizedBox(height: 20),
            Text("Título: ${movie.titulo}", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text("Año: ${movie.anio}", style: const TextStyle(fontSize: 16)),
            Text("Director: ${movie.director}", style: const TextStyle(fontSize: 16)),
            Text("Género: ${movie.genero}", style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 20),
            const Text("Sinopsis:", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text(movie.sinopsis, style: const TextStyle(fontSize: 15)),
          ],
        ),
      ),
    );
  }
}