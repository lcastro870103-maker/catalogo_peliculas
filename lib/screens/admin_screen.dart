import 'package:flutter/material.dart';
import '../models/movie_model.dart';
import '../services/movie_service.dart';

class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  final service = MovieService();

  // Controladores de texto para el alta de películas
  final tituloController = TextEditingController();
  final anioController = TextEditingController();
  final directorController = TextEditingController();
  final generoController = TextEditingController();
  final sinopsisController = TextEditingController();
  final imagenController = TextEditingController();

  @override
  void dispose() {
    // Es una buena práctica limpiar los controladores para evitar fugas de memoria
    tituloController.dispose();
    anioController.dispose();
    directorController.dispose();
    generoController.dispose();
    sinopsisController.dispose();
    imagenController.dispose();
    super.dispose();
  }

  void _limpiarFormulario() {
    tituloController.clear();
    anioController.clear();
    directorController.clear();
    generoController.clear();
    sinopsisController.clear();
    imagenController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Panel de Administración"),
        backgroundColor: Colors.red,
      ),
      body: Column(
        children: [
          // SECCIÓN 1: FORMULARIO DE ALTA
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Card(
              elevation: 4,
              child: ExpansionTile(
                initiallyExpanded: true,
                title: const Text(
                  "Dar de Alta Nueva Película", 
                  style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red)
                ),
                leading: const Icon(Icons.add_to_photos, color: Colors.red),
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                    child: Column(
                      children: [
                        TextField(controller: tituloController, decoration: const InputDecoration(labelText: "Título", isDense: true)),
                        TextField(controller: anioController, decoration: const InputDecoration(labelText: "Año", isDense: true)),
                        TextField(controller: directorController, decoration: const InputDecoration(labelText: "Director", isDense: true)),
                        TextField(controller: generoController, decoration: const InputDecoration(labelText: "Género", isDense: true)),
                        TextField(controller: sinopsisController, decoration: const InputDecoration(labelText: "Sinopsis", isDense: true)),
                        TextField(controller: imagenController, decoration: const InputDecoration(labelText: "URL Imagen", isDense: true)),
                        const SizedBox(height: 15),
                        ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green, 
                            minimumSize: const Size(double.infinity, 40)
                          ),
                          icon: const Icon(Icons.check, color: Colors.white),
                          label: const Text("Guardar Alta", style: TextStyle(color: Colors.white)),
                          onPressed: () async {
                            if (tituloController.text.isEmpty) return;

                            final nuevaPelicula = Movie(
                              id: '',
                              titulo: tituloController.text.trim(),
                              anio: anioController.text.trim(),
                              director: directorController.text.trim(),
                              genero: generoController.text.trim(),
                              sinopsis: sinopsisController.text.trim(),
                              imagen: imagenController.text.trim(),
                            );

                            await service.addMovie(nuevaPelicula);
                            _limpiarFormulario();

                            // ✅ Aquí "mounted" ya funciona perfectamente porque estamos en un StatefulWidget
                            if (mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text("Película dada de alta con éxito")),
                              );
                            }
                          },
                        ),
                        const SizedBox(height: 10),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
          
          const Divider(thickness: 2),
          
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text(
              "Películas Disponibles (Dar de Baja)", 
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)
            ),
          ),
          
          // SECCIÓN 2: LISTADO EN TIEMPO REAL PARA DAR DE BAJA
          Expanded(
            child: StreamBuilder<List<Movie>>(
              stream: service.getMovies(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                final peliculas = snapshot.data ?? [];
                return ListView.builder(
                  itemCount: peliculas.length,
                  itemBuilder: (context, index) {
                    final p = peliculas[index];
                    return ListTile(
                      leading: const Icon(Icons.movie),
                      title: Text(p.titulo),
                      subtitle: Text(p.genero),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete_forever, color: Colors.red),
                        onPressed: () async {
                          await service.deleteMovie(p.id);
                          
                          // ✅ Al estar dentro del State, "mounted" protegerá correctamente el ScaffoldMessenger
                          if (mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("'${p.titulo}' dada de baja.")),
                            );
                          }
                        },
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}