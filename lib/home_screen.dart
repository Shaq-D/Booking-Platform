import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:reservations_app/Providers/users_provider.dart';
import 'package:reservations_app/categories.dart';
import 'package:reservations_app/register_screen.dart';
import 'package:reservations_app/room.dart';
import 'package:reservations_app/rooms_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reservations_app/side_drawer.dart';
import 'package:reservations_app/users.dart';
import 'package:transparent_image/transparent_image.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() {
    return _HomeScreenState();
  }
}

class _HomeScreenState extends ConsumerState<HomeScreen> {

  bool isLoading = true;
  List<Users> users = [];
  List<Room> availableRooms = [];
  List<RoomList> rmList = [];

  @override
  void initState() {
    super.initState();
    loadRoomA();
  }

  void loadRoomA() async {
    final room = await FirebaseFirestore.instance.collection(
      'room_categories'
    ).doc('superiordeluxe').get();
    final rooms = await FirebaseFirestore.instance.collection(
      'superiordeluxe'
    ).get();
    loadUsers();
    if(room.data() == null) {
      setState(() {
        isLoading = false;
      });
      return;
    }

    final currency = currencyText.entries.firstWhere((currency) => currency.key.name == room.data()!['Currency']).key;
    final selectedCategory = categories.entries.firstWhere((category) => category.key.name == room.data()!['Category']).key;

    setState(() {
      availableRooms.add(Room(id: 'superiordeluxe', amount: room.data()!['Amount'], currency: currency, categories: selectedCategory));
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
        rmList.add(RoomList(id: 'superiordeluxe', roomName: rm.data()['room_name'], categories: selectedCategory));
      });
    }).toList();

    setState(() {
      isLoading = false;
    });
  }

  void loadUsers() async {
    final users = await FirebaseFirestore.instance.collection(
      'users'
    ).doc(firebase.currentUser!.uid).get();
    loadRoomB();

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
  }

  void loadRoomB() async {
    final room = await FirebaseFirestore.instance.collection(
      'room_categories'
    ).doc('deluxeroom').get();
    final rooms = await FirebaseFirestore.instance.collection(
      'rooms'
    ).doc('deluxeroom').get();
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
      availableRooms.add(Room(id: 'deluxeroom', amount: room.data()!['Amount'], currency: currency, categories: selectedCategory));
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
      rmList.add(RoomList(id: 'deluxeroom', roomName: rooms.data()!['room_name'], categories: selectedCategory));
    });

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
      availableRooms.add(Room(id: 'superiormini', amount: room.data()!['Amount'], currency: currency, categories: selectedCategory));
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
      rmList.add(RoomList(id: 'superiormini', roomName: rooms.data()!['room_name'], categories: selectedCategory));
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
      availableRooms.add(Room(id: 'superiorstandard', amount: room.data()!['Amount'], currency: currency, categories: selectedCategory));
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
      rmList.add(RoomList(id: 'superiorstandard', roomName: rooms.data()!['room_name'], categories: selectedCategory));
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
      availableRooms.add(Room(id: 'superiortwin', amount: room.data()!['Amount'], currency: currency, categories: selectedCategory));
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
      rmList.add(RoomList(id: 'superiortwin', roomName: rooms.data()!['room_name'], categories: selectedCategory));
    });

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget mainContent = Center(child: Text('No Rooms Available.'));
    users = ref.watch(usersProvider);

    if(isLoading) {
      mainContent = Center(
        child: CircularProgressIndicator(constraints: BoxConstraints.tight(Size.fromRadius(20)), color: Theme.of(context).appBarTheme.foregroundColor)
      );
    }

    if(availableRooms.isNotEmpty) {
      mainContent = Column(
        children: [
          Expanded(
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 1.8
              ), 
              itemCount: availableRooms.length,
              itemBuilder: (context, index) {
                return RoomsItem(
                  availableRooms[index],
                  rmList
                );
              }
            ),
          ),
          Container()
        ],
      );
    }

    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        backgroundColor: Theme.of(context).appBarTheme.foregroundColor,
        foregroundColor: Colors.white,
        title: Text(
          'La Fattoria Resort'
        ),
      ),
      drawer: SideDrawer(users),
      body: Container(
        margin: EdgeInsets.all(0),
        child: Stack(
          children: [
            FadeInImage(placeholder: MemoryImage(kTransparentImage), image: AssetImage('assets/Images/signature_by_lafattoria_424928660_17863074771092966_6596877073120356018_n.jpg'), height: double.infinity, fit: BoxFit.fitHeight),
            Positioned(
              top: 20,
              left: 18,
              right: 18,
              bottom: 200,
              child: mainContent
            )
          ]
        )
      )
    );
  }
}