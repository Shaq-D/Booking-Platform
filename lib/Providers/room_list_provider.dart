import 'package:reservations_app/room.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RoomListNotifier extends StateNotifier<List<RoomList>> {
  RoomListNotifier() : super([]);

  void addRoom(RoomList room) {
    state.add(room);
  }
}

final roomListProvider = StateNotifierProvider<RoomListNotifier, List<RoomList>>((ref) {
  return RoomListNotifier();
});