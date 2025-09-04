import 'package:reservations_app/room.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AvailableRoomsNotifier extends StateNotifier<List<Room>> {
  AvailableRoomsNotifier() : super([]);

  void addRoom(Room room) {
    state.add(room);
  }
}

final availableRoomsProvider = StateNotifierProvider<AvailableRoomsNotifier, List<Room>>((ref) {
  return AvailableRoomsNotifier();
});