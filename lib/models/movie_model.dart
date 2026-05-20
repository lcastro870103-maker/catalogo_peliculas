class Movie {
  final String id;
  final String titulo;
  final String anio;
  final String director;
  final String genero;
  final String sinopsis;
  final String imagen;

  Movie({
    required this.id,
    required this.titulo,
    required this.anio,
    required this.director,
    required this.genero,
    required this.sinopsis,
    required this.imagen,
  });

  // Mapea lo que viene de Firebase Firestore hacia tu app
  factory Movie.fromFirestore(Map<String, dynamic> data, String id) {
    return Movie(
      id: id,
      titulo: data['titulo'] ?? '',
      anio: data['anio'] ?? '',
      director: data['director'] ?? '',
      genero: data['genero'] ?? '',
      sinopsis: data['sinopsis'] ?? '',
      imagen: data['imagen'] ?? '',
    );
  }

  // Convierte el objeto Película a un formato que Firebase entienda al guardar
  Map<String, dynamic> toFirestore() {
    return {
      'titulo': titulo,
      'anio': anio,
      'director': director,
      'genero': genero,
      'sinopsis': sinopsis,
      'imagen': imagen,
    };
  }
}