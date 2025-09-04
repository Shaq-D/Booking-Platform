import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reservations_app/users.dart';

class UsersNotifier extends StateNotifier<List<Users>> {
  UsersNotifier() : super([]);

  void addUser(Users user) {
    state.add(user);
  }
}

final usersProvider = StateNotifierProvider<UsersNotifier, List<Users>>((ref) {
  return UsersNotifier();
});