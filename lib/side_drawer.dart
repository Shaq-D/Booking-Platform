import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reservations_app/settings_screen.dart';
import 'package:reservations_app/users.dart';
import 'package:reservations_app/view_rooms.dart';

class SideDrawer extends ConsumerWidget {
  const SideDrawer(this.users, {super.key});

  final List<Users> users;

  void selectMenuItem(String identifier, BuildContext context) {
    Navigator.pop(context);
    if(identifier == "Rooms") {
      Navigator.push(context, MaterialPageRoute(builder: (ctx) => ViewRooms()));
    } else if(identifier == "Settings") {
      Navigator.push(context, MaterialPageRoute(builder: (ctx) => SettingsScreen()));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Drawer(
      child: Column(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              border: BoxBorder.fromLTRB(
                top: BorderSide.none,
                left: BorderSide.none,
                right: BorderSide.none,
                bottom: BorderSide(
                  width: 1.5,
                  color: Colors.black
                )
              ),
              color: Theme.of(context).appBarTheme.foregroundColor!.withAlpha(145)
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                spacing: 10,
                children: [
                  users.first.profileImage == null ?
                  CircleAvatar(
                    backgroundColor: Colors.black38,
                    radius: 50,
                    child: Icon(
                      Icons.image_rounded,
                      size: 22,
                      color: Colors.black
                    )
                  )
                  :
                  CircleAvatar(
                    backgroundImage: NetworkImage(users.first.profileImage!),
                    radius: 50
                  ),
                  Text('${users.first.name1} ${users.first.name2}', style: Theme.of(context).textTheme.titleLarge)
                ]
              ),
            )
          ),
          ListTile(
            onTap: () => selectMenuItem('Home', context),
            splashColor: Colors.black26,
            leading: CircleAvatar(
              backgroundColor: Colors.white,
              foregroundColor: Colors.white,
              radius: 25,
              child: Icon(
                Icons.home_outlined,
                size: 24,
                color: Colors.black
              )
            ),
            title: Text(
              'Home',
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: Colors.black)
            ),
            trailing: Icon(
              Icons.chevron_right,
              size: 24,
              color: Colors.black
            )
          ),
          users.first.email.startsWith('joshuambote') ?
          ListTile(
            onTap: () => selectMenuItem('Rooms', context),
            splashColor: Colors.black26,
            leading: CircleAvatar(
              backgroundImage: NetworkImage('https://st.hzcdn.com/simgs/pictures/bedrooms/lavish-bedroom-setting-dekora-img~df2199b80c49f6fe_4-3270-1-42e5757.jpg'),
              radius: 25,
            ),
            title: Text(
              'Rooms',
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: Colors.black)
            ),
            trailing: Icon(
              Icons.chevron_right,
              size: 24,
              color: Colors.black
            )
          ): 
          ListTile(
            onTap: () => selectMenuItem('Settings', context),
            splashColor: Colors.black26,
            leading: CircleAvatar(
              backgroundColor: Colors.white,
              foregroundColor: Colors.white,
              radius: 25,
              child: Icon(
                Icons.settings,
                size: 24,
                color: Colors.black
              )
            ),
            title: Text(
              'Settings',
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: Colors.black)
            ),
            trailing: Icon(
              Icons.chevron_right,
              size: 24,
              color: Colors.black
            )
          ),
          users.first.email.startsWith('joshuambote') ? 
          ListTile(
            onTap: () => selectMenuItem('Settings', context),
            splashColor: Colors.black26,
            leading: CircleAvatar(
              backgroundColor: Colors.white,
              foregroundColor: Colors.white,
              radius: 25,
              child: Icon(
                Icons.settings,
                size: 24,
                color: Colors.black
              )
            ),
            title: Text(
              'Settings',
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: Colors.black)
            ),
            trailing: Icon(
              Icons.chevron_right,
              size: 24,
              color: Colors.black
            )
          )
          : 
          ListTile()
        ],
      )
    );
  }
}