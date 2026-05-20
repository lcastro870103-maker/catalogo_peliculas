import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'home_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final email = TextEditingController();
  final pass = TextEditingController();
  final auth = AuthService();
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Registro")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: email,
              decoration: const InputDecoration(labelText: "Correo Electrónico"),
            ),
            TextField(
              controller: pass,
              decoration: const InputDecoration(labelText: "Contraseña (mínimo 6 caracteres)"),
              obscureText: true,
            ),
            const SizedBox(height: 20),
            
            isLoading 
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    child: const Text("Registrarse"),
                    onPressed: () async {
                      if (email.text.trim().isEmpty || pass.text.trim().isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Por favor llena todos los campos")),
                        );
                        return;
                      }

                      setState(() => isLoading = true);

                      try {
                        await auth.register(email.text.trim(), pass.text.trim());
                        
                        if (context.mounted) {
                          // Al registrarse con éxito, entra directo al Catálogo
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(builder: (_) => HomeScreen()),
                            (route) => false, // Elimina el historial de pantallas previas
                          );
                        }
                      } catch (e) {
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Error al registrar: ${e.toString()}")),
                          );
                        }
                      } finally {
                        if (context.mounted) {
                          setState(() => isLoading = false);
                        }
                      }
                    },
                  )
          ],
        ),
      ),
    );
  }
}