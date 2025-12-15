import 'package:flutter/material.dart';
import 'data/repositories/user_repository.dart';
import 'ui/screens/register_screen.dart';
import 'ui/screens/list_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final userRepository = UserRepository();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(userRepository: userRepository),
    );
  }
}

class HomeScreen extends StatelessWidget {
  final UserRepository userRepository;

  const HomeScreen({super.key, required this.userRepository});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Gestión de Usuarios')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              child: const Text('Registrar Usuario'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        RegisterScreen(userRepository: userRepository),
                  ),
                );
              },
            ),
            ElevatedButton(
              child: const Text('Ver Usuarios'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        ListScreen(userRepository: userRepository),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
