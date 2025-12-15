import '../../domain/models/user.dart';

class UserRepository {
  final List<User> _users = [];

  void addUser(User user) {
    _users.add(user);
  }

  List<User> getUsers() {
    return _users;
  }
}
