import 'package:flutter/material.dart';
import '../../data/repositories/user_repository.dart';

class ListScreen extends StatelessWidget {
  final UserRepository userRepository;

  const ListScreen({super.key, required this.userRepository});

  @override
  Widget build(BuildContext context) {
    final users = userRepository.getUsers();

    return Scaffold(
      appBar: AppBar(title: const Text('Lista de Usuarios')),
      body: ListView.builder(
        itemCount: users.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(users[index].name),
            subtitle: Text(users[index].email),
          );
        },
      ),
    );
  }
}
