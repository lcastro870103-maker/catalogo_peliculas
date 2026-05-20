import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/movie_model.dart';

class MovieService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Obtener las películas en tiempo real para tu catálogo
  Stream<List<Movie>> getMovies() {
    return _db
        .collection('movies')
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return Movie.fromFirestore(doc.data(), doc.id);
      }).toList();
    });
  }

  // Método para DAR DE ALTA
  Future<void> addMovie(Movie movie) async {
    await _db.collection('movies').add(movie.toFirestore());
  }

  // Método para DAR DE BAJA (Requisito indispensable de tu rúbrica)
  Future<void> deleteMovie(String id) async {
    await _db.collection('movies').doc(id).delete();
  }
}