import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reservations_app/Providers/users_provider.dart';
import 'package:reservations_app/change_password.dart';
import 'package:reservations_app/main.dart';
import 'package:reservations_app/register_screen.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() {
    return _SettingsScreenState();
  }
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Container(
        margin: EdgeInsets.all(0),
        child: ref.watch(usersProvider)[0].profileImage == null ?
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.black12,
                radius: 30,
                child: Icon(
                  Icons.person,
                  size: 24,
                  color: Colors.black
                )
              ),
              title: Text(
                '${ref.watch(usersProvider)[0].name1} ${ref.watch(usersProvider)[0].name2}',
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: Colors.black)
              ),
              subtitle: Text(
                ref.watch(usersProvider)[0].email,
                style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Colors.black38)
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 40),
              child: InkWell(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (ctx) => ChangePassword()));
                },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ListTile(
                      title: Text(
                        'Change Password',
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: Colors.black)
                      ),
                      trailing: Icon(
                        CupertinoIcons.arrow_right,
                        size: 24,
                        color: Colors.black
                      )
                    ),
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 0, vertical: 0),
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: Colors.black,
                            width: 0.7
                          )
                        )
                      ),
                    )
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 22),
              child: InkWell(
                onTap: () {
                  firebase.signOut();
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (ctx) => MyApp()));
                },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ListTile(
                      title: Text(
                        'Sign Out',
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: Colors.black)
                      ),
                      trailing: Icon(
                        Icons.exit_to_app,
                        size: 24,
                        color: Colors.black
                      )
                    ),
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 0, vertical: 0),
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: Colors.black,
                            width: 0.7
                          )
                        )
                      ),
                    )
                  ],
                ),
              ),
            ),
          ]
        )
        : 
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ListTile(
              leading: CircleAvatar(
                backgroundImage: NetworkImage(
                  ref.watch(usersProvider)[0].profileImage!
                ),
                radius: 30,
              ),
              title: Text(
                '${ref.watch(usersProvider)[0].name1} ${ref.watch(usersProvider)[0].name2}',
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: Colors.black)
              ),
              subtitle: Text(
                ref.watch(usersProvider)[0].email,
                style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Colors.black38)
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 40),
              child: InkWell(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (ctx) => ChangePassword()));
                },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ListTile(
                      title: Text(
                        'Change Password',
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: Colors.black)
                      ),
                      trailing: Icon(
                        CupertinoIcons.arrow_right,
                        size: 24,
                        color: Colors.black
                      )
                    ),
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 0, vertical: 0),
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: Colors.black,
                            width: 0.7
                          )
                        )
                      ),
                    )
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 22),
              child: InkWell(
                onTap: () {
                  firebase.signOut();
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (ctx) => MyApp()));
                },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ListTile(
                      title: Text(
                        'Sign Out',
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: Colors.black)
                      ),
                      trailing: Icon(
                        Icons.exit_to_app,
                        size: 24,
                        color: Colors.black
                      )
                    ),
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 0, vertical: 0),
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: Colors.black,
                            width: 0.7
                          )
                        )
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        )
      )
    );
  }
}