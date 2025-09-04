import 'package:reservations_app/Providers/room_list_provider.dart';
import 'package:reservations_app/categories.dart';
import 'package:reservations_app/register_screen.dart';
import 'package:reservations_app/room.dart';
import 'package:reservations_app/room_detail.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RoomsItem extends ConsumerStatefulWidget {
  const RoomsItem(this.room, this.rmList, {super.key});

  final Room room;
  final List<RoomList> rmList;

  @override
  ConsumerState<RoomsItem> createState() {
    return _RoomsItemState();
  }
}

class _RoomsItemState extends ConsumerState<RoomsItem> with TickerProviderStateMixin {

  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(
        milliseconds: 1000
      ),
      upperBound: 1,
      lowerBound: 0
    )..forward();
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  
  void navigateToRoomDetail(BuildContext context, WidgetRef ref) {

    List<RoomList> filteredRoomList;

    if(firebase.currentUser!.email!.startsWith("joshuambote")) {
      filteredRoomList = ref.watch(roomListProvider).where((rm) => rm.categories == widget.room.categories).toList();
    } else {
      filteredRoomList = widget.rmList.where((rm) => rm.categories == widget.room.categories).toList();
    }
    
    Navigator.push(context, MaterialPageRoute(builder: (ctx) => RoomDetail(filteredRoomList, widget.room)));
  }

  // void _addPrice(BuildContext context, Room room) async {
  //   setState(() {
  //     addPrice = false;
  //   });
  //   final roomPrice = await showModalBottomSheet<Room>(context: context, builder: (ctx) => AddPrice(widget.room));

  //   if(roomPrice == null) {
  //     return;
  //   }

  //   setState(() {
  //     room = roomPrice;
  //     ref.read(availableRoomsProvider.notifier).addRoom(room);
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => navigateToRoomDetail(context, ref),
      child: FadeTransition(
        opacity: Tween(
          begin: 0.0,
          end: 1.0
        ).animate(_animation),
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: categories[widget.room.categories]!.color,
          ),
          child: Text(
            categories[widget.room.categories]!.name,
            style: Theme.of(context).textTheme.bodySmall!.copyWith(fontSize: 22),
            textAlign: TextAlign.center
          ),
        ),
      ),
    );
  }
}