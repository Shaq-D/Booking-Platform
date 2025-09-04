import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:reservations_app/categories.dart';
import 'package:reservations_app/room.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AddNewRoom extends ConsumerStatefulWidget {
  const AddNewRoom(this.room, {super.key});

  final Room room;

  @override
  ConsumerState<AddNewRoom> createState() => _AddNewRoomState();
}

class _AddNewRoomState extends ConsumerState<AddNewRoom> {

  String? roomName;
  bool isSending = false;
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.foregroundColor,
        foregroundColor: Colors.white,
        title: Text(
          'Add Room(${categories[widget.room.categories]!.name})',
          style: TextStyle(color: categories[widget.room.categories]!.color)
        )
      ),
      body: Container(
        margin: EdgeInsets.all(0),
        padding: EdgeInsets.only(top: 15),
        decoration: BoxDecoration(
          color: Theme.of(context).appBarTheme.foregroundColor!.withAlpha(100)
        ),
        child: Form(
          key: _formKey,
          child: Column(
            spacing: 15,
            children: [
              TextFormField(
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.only(left: 10),
                  focusedBorder: UnderlineInputBorder(
                    borderRadius: BorderRadius.circular(0),
                    borderSide: BorderSide(
                      width: 1.4,
                      color: Colors.black38
                    )
                  ),
                  label: Text(
                    'Room Name',
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: Colors.white54)
                  )
                ),
                style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Colors.black),
                onSaved: (newValue) {
                  roomName = newValue;
                },
                validator: (value) {
                  if(value == null) {
                    return '';
                  }
                  if(value.isEmpty) { 
                    return "Can't be blank.";
                  } else if(!value.startsWith("0")) {
                    return "Invalid text";
                  } else {
                    return null;
                  }
                },
              ),
              isSending ?
              Center(
                child: CircularProgressIndicator()
              ):
              Row(
                children: [
                  OutlinedButton(
                    onPressed: () {
                      _formKey.currentState!.reset();
                      Navigator.pop(context);
                    }, 
                    style: OutlinedButton.styleFrom(
                      side: BorderSide.none
                    ),
                    child: Text(
                      'Cancel',
                      style: Theme.of(context).textTheme.bodySmall
                    )
                  ),
                  ElevatedButton(
                    onPressed: () async {
                      if(_formKey.currentState!.validate()) {
                        _formKey.currentState!.save();

                        setState(() {
                          isSending = true;
                        });

                        final rooms = await FirebaseFirestore.instance.collection(
                          widget.room.categories.name
                        ).doc(roomName).get();

                        if(rooms.data() != null) {
                          setState(() {
                            isSending = false;
                          });
                          if(!context.mounted) {
                            return;
                          }
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              backgroundColor: Theme.of(context).appBarTheme.foregroundColor,
                              duration: Duration(
                                seconds: 3
                              ),
                              content: Text('Room already exists', style: Theme.of(context).textTheme.bodyMedium!.copyWith(fontSize: 20))
                            )
                          );
                          return;
                        }

                        await FirebaseFirestore.instance.collection(
                          widget.room.categories.name
                        ).doc(roomName).set({
                          'room_name' : roomName,
                          'Category' : widget.room.categories.name
                        });

                        if(!context.mounted) {
                          return;
                        }

                        Navigator.pop(context, RoomList(id: widget.room.categories.name, roomName: roomName!, categories: widget.room.categories));
                      }
                      _formKey.currentState!.validate();
                    }, 
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).appBarTheme.foregroundColor,
                      side: BorderSide(
                        color: Colors.black,
                        width: 1.4
                      )
                    ),
                    child: Text(
                      'Add Room',
                      style: Theme.of(context).textTheme.bodySmall
                    )
                  )
                ]
              )
            ],
          ),
        )
      )
    );
  }
}