import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reservations_app/Providers/available_rooms.dart';
import 'package:reservations_app/Providers/room_list_provider.dart';
import 'package:reservations_app/add_room.dart';
import 'package:reservations_app/categories.dart';
import 'package:reservations_app/room.dart';
import 'package:reservations_app/room_detail.dart';

class ViewRooms extends ConsumerStatefulWidget {
  const ViewRooms({super.key});

  @override
  ConsumerState<ViewRooms> createState() {
    return _ViewRoomsState();
  }
}

class _ViewRoomsState extends ConsumerState<ViewRooms> {

  List<Room> availableRooms = [];

  void addRoom() async {
    final room = await Navigator.push<Room>(context, MaterialPageRoute(builder: (ctx) => AddRoom()));

    if(room != null) {
      setState(() {
        ref.read(availableRoomsProvider.notifier).addRoom(room);
      });
    }
  }

  void removeRoom(Room room, BuildContext context) async {
    final rooms = await FirebaseFirestore.instance.collection(
      room.id
    ).get();

    if(rooms.docs.isNotEmpty) {
      if(!context.mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Theme.of(context).appBarTheme.foregroundColor!.withAlpha(150),
          content: Text(
            'You cannot currently remove this room at this time',
            style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Colors.white, fontSize: 22)
          )
        )
      );
      return;
    }

    await FirebaseFirestore.instance.collection(
      'room_categories'
    ).doc(room.id).delete();

    setState(() {
      ref.watch(availableRoomsProvider).remove(room);
    });

    // setState(() {
    //   final filteredList = ref.watch(roomListProvider).where((rm) => rm.categories == room.categories).toList();
    //   filteredList.clear();
    // });
  }

  void navigateToRoomsScreen(BuildContext context, Room room) {
    final filteredRoomList = ref.watch(roomListProvider).where((rm) => rm.categories == room.categories).toList();
    Navigator.push(context, MaterialPageRoute(builder: (ctx) => RoomDetail(filteredRoomList, room)));
  }

  @override
  Widget build(BuildContext context) {
    availableRooms = ref.watch(availableRoomsProvider);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.foregroundColor,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: addRoom, 
            icon: Icon(
              Icons.add,
              size: 22
            )
          )
        ]
      ),
      body: Container(
        margin: EdgeInsets.all(0),
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 20),
        child: ListView.builder(
          itemCount: availableRooms.length,
          itemBuilder: (context, index) {
            return Dismissible(
              key: ValueKey(availableRooms[index]),
              direction: DismissDirection.startToEnd,
              background: Container(
                padding: EdgeInsets.only(left: 10),
                alignment: Alignment.centerLeft,
                decoration: BoxDecoration(
                  color: categories[availableRooms[index].categories]!.color,
                  borderRadius: BorderRadius.circular(10)
                ),
                child: Icon(
                  CupertinoIcons.trash,
                  size: 22,
                  color: Colors.black
                ),
              ),
              onDismissed: (direction) => removeRoom(availableRooms[index], context),
              child: ListTile(
                onTap: () => navigateToRoomsScreen(context, availableRooms[index]),
                leading: CircleAvatar(
                  radius: 35,
                  backgroundImage: AssetImage(categories[availableRooms[index].categories]!.image),
                ),
                title: Text(
                  categories[availableRooms[index].categories]!.name,
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: Colors.black, fontSize: 23)
                ),
                subtitle: Text(
                  '${currencyText[availableRooms[index].currency]} ${availableRooms[index].amount.toStringAsFixed(2)}',
                  style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Colors.black38)
                )
              ),
            );
          },
        )
      )
    );
  }
}