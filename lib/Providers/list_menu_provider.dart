// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:reservations_app/main.dart';
// import 'package:reservations_app/view_rooms.dart';

// class ListMenuNotifier extends StateNotifier<String> {
//   ListMenuNotifier() : super('Home');

//   void selectMenuItem(String identifier, BuildContext context) {
//     Navigator.pop(context);
//     if(identifier == "Rooms") {
//       if(state == "Home") {
//         state = identifier;
//         Navigator.pushReplacement(context, MaterialPageRoute(builder: (ctx) => ViewRooms()));
//       }
//     } else {
//       if(state == "Rooms") {
//         state = identifier;
//         Navigator.pushReplacement(context, MaterialPageRoute(builder: (ctx) => MyApp()));
//       }
//     }
//   }
// }

// final listMenuProvider = StateNotifierProvider<ListMenuNotifier, String>((ref) {
//   return ListMenuNotifier();
// });