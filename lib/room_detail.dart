import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:reservations_app/Providers/room_list_provider.dart';
import 'package:reservations_app/add_new_room.dart';
import 'package:reservations_app/additional_info.dart';
import 'package:reservations_app/categories.dart';
import 'package:reservations_app/register_screen.dart';
import 'package:reservations_app/room.dart';
import 'package:flutter/material.dart';
import 'package:transparent_image/transparent_image.dart';

class RoomDetail extends ConsumerStatefulWidget {
  const RoomDetail(this.roomList, this.room, {super.key});

  final List<RoomList> roomList;
  final Room room;

  @override
  ConsumerState<RoomDetail> createState() {
    return _RoomDetailState();
  }
}

class _RoomDetailState extends ConsumerState<RoomDetail> {

  DateTime? checkInDate;
  DateTime? checkOutDate;
  int guests = 0;
  int? nights;

  void checkIn() async {
    final currentDate = DateTime.now();
    final pickedDate = await showDatePicker(context: context, firstDate: DateTime(currentDate.year, currentDate.month, currentDate.day), lastDate: DateTime(currentDate.year + 1, currentDate.month, currentDate.day));

    if(pickedDate == null) {
      return;
    }

    setState(() {
      checkInDate = pickedDate;
    });
    
    setState(() {
      if(checkInDate == null || checkOutDate == null) {
        nights = 0;
      } else if(checkOutDate!.difference(checkInDate!).inDays.toInt() <= 0) {
        nights = null;
      } else if(checkOutDate!.difference(checkInDate!).inDays.toInt() > 0) {
        nights = checkOutDate!.difference(checkInDate!).inDays;
      }
    });

  }

  void checkOut() async {
    final currentDate = DateTime.now();
    final pickedDate = await showDatePicker(context: context, firstDate: DateTime(currentDate.year, currentDate.month, currentDate.day), lastDate: DateTime(currentDate.year + 1, currentDate.month, currentDate.day));

    if(pickedDate == null) {
      return;
    }

    setState(() {
      checkOutDate = pickedDate;
    });

    setState(() {
      if(checkInDate == null || checkOutDate == null) {
        nights = 0;
      } else if(checkOutDate!.difference(checkInDate!).inDays.toInt() <= 0) {
        nights = null;
      } else if(checkOutDate!.difference(checkInDate!).inDays.toInt() > 0) {
        nights = checkOutDate!.difference(checkInDate!).inDays;
      }
    });

  }

  void increment() {
    if(guests < 1 || guests < 2) {
      setState(() {
        guests++;
      });
    }
  }

  void decrement() {
    if(guests == 2 || guests >= 1) {
      setState(() {
        guests--; 
      });
    }
  }

  void addRoom() async {
    final room = await Navigator.push<RoomList>(context, MaterialPageRoute(builder: (ctx) => AddNewRoom(widget.room)));

    if(room == null) {
      return;
    }

    setState(() {
      ref.read(roomListProvider.notifier).addRoom(room);
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Theme.of(context).appBarTheme.foregroundColor,
          content: Text(
            'Room is Added',
            style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: Colors.white, fontSize: 20),
          )
        )
      );
    });
  }

  void removeRoom(RoomList room, BuildContext context) async {
    await FirebaseFirestore.instance.collection(
      room.id
    ).doc(room.roomName).delete();

    setState(() {
      ref.watch(roomListProvider).remove(room);
    });

    if(!context.mounted) {
      return;
    }

    Navigator.pop(context);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: Duration(
          seconds: 3
        ),
        backgroundColor: Theme.of(context).appBarTheme.foregroundColor,
        content: Text(
          'Room deleted', 
          style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Colors.white)
        )
      )
    );

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: !firebase.currentUser!.email!.startsWith("joshuambote") ?
      AppBar(
        backgroundColor: Theme.of(context).appBarTheme.foregroundColor,
        foregroundColor: Colors.white,
        title: Text(
          categories[widget.room.categories]!.name,
          style: TextStyle(color: categories[widget.room.categories]!.color)
        ),
      )
      : 
      AppBar(
        backgroundColor: Theme.of(context).appBarTheme.foregroundColor,
        foregroundColor: Colors.white,
        title: Text(
          categories[widget.room.categories]!.name,
          style: TextStyle(color: categories[widget.room.categories]!.color)
        ),
        actions: [
          IconButton(
            onPressed: addRoom, 
            icon: Icon(
              Icons.add,
              size: 22,
            )
          )
        ],
      ),
      body: !firebase.currentUser!.email!.startsWith("joshuambote") ?
      Container(
        margin: EdgeInsets.all(0),
        height: double.infinity,
        child: SingleChildScrollView(
          child: Column(
            spacing: 10,
            children: [
              Stack(
                children: [
                  FadeInImage(placeholder: MemoryImage(kTransparentImage), image: AssetImage(categories[widget.room.categories]!.image)),
                  Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    bottom: 0,
                    child: Container(
                      padding: EdgeInsets.only(bottom: 15, left: 15),
                      decoration: BoxDecoration(
                        color: Colors.black26
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                checkInDate == null ?
                                OutlinedButton.icon(
                                  onPressed: checkIn, 
                                  style: OutlinedButton.styleFrom(
                                    side: BorderSide.none
                                  ),
                                  icon: Text(
                                    'Check In',
                                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(fontSize: 20)
                                  ),
                                  label: Icon(
                                    Icons.arrow_drop_down,
                                    size: 26,
                                    color: Colors.white
                                  )
                                )
                                : 
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Check In',
                                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(fontSize: 20)
                                    ),
                                    OutlinedButton.icon(
                                      onPressed: checkIn, 
                                      style: OutlinedButton.styleFrom(
                                        side: BorderSide.none
                                      ),
                                      icon: Text(
                                        checkInDate == null ? 'Check In' : DateFormat.MMMd().format(checkInDate!),
                                        style: Theme.of(context).textTheme.bodySmall!.copyWith(fontSize: 20, color: categories[widget.room.categories]!.color)
                                      ),
                                      label: Icon(
                                        Icons.arrow_drop_down,
                                        size: 26,
                                        color: Colors.white
                                      )
                                    ),
                                  ],
                                ),
                                checkOutDate == null ?
                                OutlinedButton.icon(
                                  onPressed: checkOut, 
                                  style: OutlinedButton.styleFrom(
                                    side: BorderSide.none
                                  ),
                                  icon: Text(
                                    'Check Out',
                                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(fontSize: 20)
                                  ),
                                  label: Icon(
                                    Icons.arrow_drop_down,
                                    size: 26,
                                    color: Colors.white
                                  )
                                )
                                :
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Check Out',
                                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(fontSize: 20)
                                    ),
                                    OutlinedButton.icon(
                                      onPressed: checkOut, 
                                      style: OutlinedButton.styleFrom(
                                        side: BorderSide.none
                                      ),
                                      icon: Text(
                                        checkOutDate == null ? 'Check Out' : DateFormat.MMMd().format(checkOutDate!),
                                        style: Theme.of(context).textTheme.bodySmall!.copyWith(fontSize: 20, color: categories[widget.room.categories]!.color)
                                      ),
                                      label: Icon(
                                        Icons.arrow_drop_down,
                                        size: 26,
                                        color: Colors.white
                                      )
                                    ),
                                  ],
                                ),
                                checkOutDate == null ? SizedBox(width: 0,) : SizedBox(width: 40,),
                                Padding(
                                  padding: const EdgeInsets.only(right: 12),
                                  child: Column(
                                    children: [
                                      Text(
                                        'Guests',
                                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(fontSize: 20)
                                      ),
                                      Row(
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        spacing: 1.5,
                                        children: [
                                          Text(
                                            guests.toString(),
                                            style: Theme.of(context).textTheme.bodyMedium!.copyWith(fontSize: 26)
                                          ),
                                          Column(
                                            children: [
                                              IconButton(
                                                onPressed: increment,
                                                constraints: BoxConstraints.tight(Size.fromRadius(10)),
                                                icon: Icon(
                                                  Icons.add,
                                                  size: 18,
                                                  color: Colors.white
                                                ),
                                              ),
                                              IconButton(
                                                alignment: Alignment.topCenter,
                                                onPressed: decrement,
                                                constraints: BoxConstraints.tight(Size.fromRadius(10)),
                                                icon: Icon(
                                                  Icons.minimize,
                                                  size: 18,
                                                  color: Colors.white
                                                ),
                                              )
                                            ],
                                          )
                                        ],
                                      )
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                          Row(
                            spacing: 40,
                            children: [
                              Text(
                                '${currencyText[widget.room.currency]} ${widget.room.amount.toStringAsFixed(0)} / PER NIGHT',
                                style: Theme.of(context).textTheme.bodySmall
                              ),
                              Row(
                                children: [
                                  Text(
                                    'Nights: ',
                                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(fontSize: 20)
                                  ),
                                  Text(
                                    nights == null ? '' : nights.toString(),
                                    style: Theme.of(context).textTheme.bodySmall!.copyWith(fontSize: 20)
                                  )
                                ]
                              )
                            ],
                          ),
                        ],
                      )
                    )
                  )
                ]
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  spacing: 10,
                  children: [
                    Text(
                      shortDescription[widget.room.categories]!,
                      style: GoogleFonts.lobster(
                        color: Colors.black,
                        fontSize: 20,
                      ),
                    ),
                    Text(
                      'Features',
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: Colors.black, fontSize: 22),
                      textAlign: TextAlign.center,
                    ),
                    ...roomFeatures[widget.room.categories]!.map((rm) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        spacing: 0,
                        children: [
                          Text(
                            rm.title,
                            style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Colors.black, fontSize: 20, fontWeight: FontWeight.w600),
                          ),
                          Text(
                            rm.description,
                            style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Colors.black, fontSize: 18)
                          )
                        ],
                      );
                    }),
                    OutlinedButton(
                      onPressed: () {
                        showCupertinoModalPopup(
                          context: context,
                          builder: (context) {
                            return Dismissible(
                              key: ObjectKey(AdditionalInfo(widget.room.categories)),
                              direction: DismissDirection.up,
                              onDismissed: (direction) => Navigator.pop(context),
                              child: AdditionalInfo(widget.room.categories)
                            );
                          },
                        );
                      }, 
                      style: OutlinedButton.styleFrom(
                        side: BorderSide.none,
                      ),
                      child: Text(
                        'More Info',
                        style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Colors.black, fontSize: 20, decoration: TextDecoration.underline, decorationThickness: 1.7)
                      )
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 10, bottom: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            'Select Your Room',
                            style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: Colors.black, fontSize: 22)
                          ),
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                ...widget.roomList.map((rm) {
                                  return OutlinedButton.icon(
                                    onPressed: () {}, 
                                    style: OutlinedButton.styleFrom(
                                      side: BorderSide.none
                                    ),
                                    label: Text(rm.roomName, style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Colors.black, fontSize: 22),),
                                    icon: Icon(
                                      Icons.bed_outlined,
                                      size: 32,
                                      color: Colors.black
                                    )
                                  );
                                })
                              ],
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ]
          ),
        ),
      )
      : 
      Container(
        margin: EdgeInsets.all(0),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 5,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.3
          ), 
          itemCount: widget.roomList.length,
          itemBuilder: (context, index) {
            return InkWell(
              onDoubleTap: () => removeRoom(widget.roomList[index], context),
              splashColor: Colors.black26,
              child: Stack(
                children: [
                  Icon(
                    Icons.bed_outlined,
                    size: 45,
                    color: categories[widget.room.categories]!.color
                  ),
                  Positioned(
                    top: 0,
                    left: 0,
                    right: 25,
                    bottom: 25,
                    child: Container(
                      padding: EdgeInsets.only(left: 10, top: 8),
                      alignment: Alignment.centerLeft,
                      child: Text(
                        widget.roomList[index].roomName,
                        style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Colors.black, fontSize: 18),
                      ),
                    ),
                  )
                ],
              ),
            );
          },
        ),
      )
    );
  }
}