import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final auth = FirebaseAuth.instance;

  Future<void> register(String email, String pass) async {
    await auth.createUserWithEmailAndPassword(
      email: email,
      password: pass,
    );
  }

  Future<void> login(String email, String pass) async {
    await auth.signInWithEmailAndPassword(
      email: email,
      password: pass,
    );
  }

  Future<void> logout() async {
    await auth.signOut();
  }
}