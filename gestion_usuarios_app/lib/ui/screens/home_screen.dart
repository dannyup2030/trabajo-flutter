import 'package:flutter/material.dart';
import '../../data/repositories/user_repository.dart';
import 'register_screen.dart';
import 'list_screen.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  // Repositorio compartido
  final UserRepository userRepository = UserRepository();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Inicio')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Bienvenido a la App de Gestión de Usuarios',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            // BOTÓN REGISTRAR
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => RegisterScreen(
                      userRepository: userRepository,
                    ),
                  ),
                );
              },
              child: const Text('Registrar Usuario'),
            ),

            // BOTÓN LISTAR
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ListScreen(
                      userRepository: userRepository,
                    ),
                  ),
                );
              },
              child: const Text('Ver Usuarios'),
            ),
          ],
        ),
      ),
    );
  }
}
