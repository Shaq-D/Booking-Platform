
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reservations_app/Providers/available_rooms.dart';
import 'package:reservations_app/Providers/room_list_provider.dart';
import 'package:reservations_app/Providers/users_provider.dart';
import 'package:reservations_app/categories.dart';
import 'package:reservations_app/register_screen.dart';
import 'package:reservations_app/room.dart';
import 'package:reservations_app/side_drawer.dart';
import 'package:reservations_app/users.dart';

class AdminScreen extends ConsumerStatefulWidget {
  const AdminScreen({super.key});

  @override
  ConsumerState<AdminScreen> createState() {
    return _AdminScreenState();
  }
}

class _AdminScreenState extends ConsumerState<AdminScreen> {

  bool isLoading = true;
  List<Users> users = [];

  @override
  void initState() {
    super.initState();
    loadUsers();
  }

  void loadUsers() async {
    final users = await FirebaseFirestore.instance.collection(
      'users'
    ).doc(firebase.currentUser!.uid).get();
    loadRoomA();

    if(!users.exists) {
      setState(() {
        isLoading = false;
      });
      return;
    }

    setState(() {
      if(users.data()!['image_url'] != null) {
        ref.read(usersProvider.notifier).addUser(Users(id: firebase.currentUser!.uid, name1: users.data()!['first_name'], name2: users.data()!['last_name'], email: users.data()!['email'], profileImage: users.data()!['image_url']));
      } else {
        ref.read(usersProvider.notifier).addUser(Users(id: firebase.currentUser!.uid, name1: users.data()!['first_name'], name2: users.data()!['last_name'], email: users.data()!['email'], profileImage: null));
      }
    });
    setState(() {
      isLoading = false;
    });
  }

  void loadRoomA() async {
    final room = await FirebaseFirestore.instance.collection(
      'room_categories'
    ).doc('superiordeluxe').get();
    final rooms = await FirebaseFirestore.instance.collection(
      'superiordeluxe'
    ).get();
    loadRoomB();
    if(room.data() == null) {
      setState(() {
        isLoading = false;
      });
      return;
    }

    final currency = currencyText.entries.firstWhere((currency) => currency.key.name == room.data()!['Currency']).key;
    final selectedCategory = categories.entries.firstWhere((category) => category.key.name == room.data()!['Category']).key;

    setState(() {
      ref.read(availableRoomsProvider.notifier).addRoom(Room(id: 'superiordeluxe', amount: room.data()!['Amount'], currency: currency, categories: selectedCategory));
    });
    
    setState(() {
      isLoading = false;
    });

    if(rooms.docs.isEmpty) {
      setState(() {
        isLoading = false;
      });
      return;
    }

    rooms.docs.map((rm) {
      return setState(() {
        ref.read(roomListProvider.notifier).addRoom(RoomList(id: 'superiordeluxe', roomName: rm.data()['room_name'], categories: selectedCategory));
      });
    }).toList();

    setState(() {
      isLoading = false;
    });
  }

  void loadRoomB() async {
    final room = await FirebaseFirestore.instance.collection(
      'room_categories'
    ).doc('deluxeroom').get();
    final rooms = await FirebaseFirestore.instance.collection(
      'deluxeroom'
    ).get();
    loadRoomC();
    if(room.data() == null) {
      setState(() {
        isLoading = false;
      });
      return;
    }

    final currency = currencyText.entries.firstWhere((currency) => currency.key.name == room.data()!['Currency']).key;
    final selectedCategory = categories.entries.firstWhere((category) => category.key.name == room.data()!['Category']).key;

    setState(() {
      ref.read(availableRoomsProvider.notifier).addRoom(Room(id: 'deluxeroom', amount: room.data()!['Amount'], currency: currency, categories: selectedCategory));
    });

    setState(() {
      isLoading = false;
    });

    if(rooms.docs.isEmpty) {
      setState(() {
        isLoading = false;
      });
      return;
    }

    rooms.docs.map((rm) {
      return setState(() {
        ref.read(roomListProvider.notifier).addRoom(RoomList(id: 'deluxeroom', roomName: rm.data()['room_name'], categories: selectedCategory));
      });
    }).toList();

    setState(() {
      isLoading = false;
    });
  }

  void loadRoomC() async {
    final room = await FirebaseFirestore.instance.collection(
      'room_categories'
    ).doc('superiormini').get();
    final rooms = await FirebaseFirestore.instance.collection(
      'rooms'
    ).doc('superiormini').get();
    loadRoomD();
    if(room.data() == null) {
      setState(() {
        isLoading = false;
      });
      return;
    }

    final currency = currencyText.entries.firstWhere((currency) => currency.key.name == room.data()!['Currency']).key;
    final selectedCategory = categories.entries.firstWhere((category) => category.key.name == room.data()!['Category']).key;

    setState(() {
      ref.read(availableRoomsProvider.notifier).addRoom(Room(id: 'superiormini', amount: room.data()!['Amount'], currency: currency, categories: selectedCategory));
    });

    setState(() {
      isLoading = false;
    });

    if(rooms.data() == null) {
      setState(() {
        isLoading = false;
      });
      return;
    }

    setState(() {
      ref.read(roomListProvider.notifier).addRoom(RoomList(id: 'superiormini', roomName: rooms.data()!['room_name'], categories: selectedCategory));
    });

    setState(() {
      isLoading = false;
    });
  }

  void loadRoomD() async {
    final room = await FirebaseFirestore.instance.collection(
      'room_categories'
    ).doc('superiorstandard').get();
    final rooms = await FirebaseFirestore.instance.collection(
      'rooms'
    ).doc('superiorstandard').get();
    loadRoomE();
    if(room.data() == null) {
      setState(() {
        isLoading = false;
      });
      return;
    }

    final currency = currencyText.entries.firstWhere((currency) => currency.key.name == room.data()!['Currency']).key;
    final selectedCategory = categories.entries.firstWhere((category) => category.key.name == room.data()!['Category']).key;

    setState(() {
      ref.read(availableRoomsProvider.notifier).addRoom(Room(id: 'superiorstandard', amount: room.data()!['Amount'], currency: currency, categories: selectedCategory));
    });

    setState(() {
      isLoading = false;
    });

    if(rooms.data() == null) {
      setState(() {
        isLoading = false;
      });
      return;
    }

    setState(() {
      ref.read(roomListProvider.notifier).addRoom(RoomList(id: 'superiorstandard', roomName: rooms.data()!['room_name'], categories: selectedCategory));
    });

    setState(() {
      isLoading = false;
    });
  }

  void loadRoomE() async {
    final room = await FirebaseFirestore.instance.collection(
      'room_categories'
    ).doc('superiortwin').get();
    final rooms = await FirebaseFirestore.instance.collection(
      'rooms'
    ).doc('superiortwin').get();
    if(room.data() == null) {
      setState(() {
        isLoading = false;
      });
      return;
    }

    final currency = currencyText.entries.firstWhere((currency) => currency.key.name == room.data()!['Currency']).key;
    final selectedCategory = categories.entries.firstWhere((category) => category.key.name == room.data()!['Category']).key;

    setState(() {
      ref.read(availableRoomsProvider.notifier).addRoom(Room(id: 'superiortwin', amount: room.data()!['Amount'], currency: currency, categories: selectedCategory));
    });

    setState(() {
      isLoading = false;
    });

    if(rooms.data() == null) {
      setState(() {
        isLoading = false;
      });
      return;
    }

    setState(() {
      ref.read(roomListProvider.notifier).addRoom(RoomList(id: 'superiortwin', roomName: rooms.data()!['room_name'], categories: selectedCategory));
    });

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget mainContent = Center();
    users = ref.watch(usersProvider);

    if(isLoading) {
      mainContent = Center(
        child: CircularProgressIndicator(
          color: Theme.of(context).appBarTheme.foregroundColor,
          constraints: BoxConstraints.tight(Size.fromRadius(17))
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.foregroundColor,
        foregroundColor: Colors.white,
        title: Text('Admin Dashboard'),
      ),
      drawer: SideDrawer(users),
      body: Container(
        margin: EdgeInsets.all(0),
        padding: EdgeInsets.all(30),
        child: mainContent
      )
    );
  }
}