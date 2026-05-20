import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'home_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final email = TextEditingController();
  final pass = TextEditingController();
  final auth = AuthService();
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Iniciar Sesión")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: email, 
              decoration: const InputDecoration(labelText: "Correo Electrónico")
            ),
            TextField(
              controller: pass, 
              decoration: const InputDecoration(labelText: "Contraseña"), 
              obscureText: true
            ),
            const SizedBox(height: 20),
            
            isLoading 
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    child: const Text("Ingresar"),
                    onPressed: () async {
                      if (email.text.trim().isEmpty || pass.text.trim().isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Por favor llena todos los campos")),
                        );
                        return;
                      }

                      setState(() => isLoading = true);

                      try {
                        await auth.login(email.text.trim(), pass.text.trim());
                        
                        if (context.mounted) {
                          // Navega al catálogo quitando la pantalla de login del historial
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (_) => HomeScreen()),
                          );
                        }
                      } catch (e) {
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Error de acceso: ${e.toString()}")),
                          );
                        }
                      } finally {
                        if (context.mounted) {
                          setState(() => isLoading = false);
                        }
                      }
                    },
                  ),

            TextButton(
              child: const Text("¿No tienes cuenta? Crear cuenta"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => RegisterScreen()),
                );
              },
            )
          ],
        ),
      ),
    );
  }
}