import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reservations_app/Providers/users_provider.dart';
import 'package:reservations_app/register_screen.dart';

class ChangePassword extends ConsumerStatefulWidget {
  const ChangePassword({super.key});

  @override
  ConsumerState<ChangePassword> createState() {
    return _ChangePasswordState();
  }
}

class _ChangePasswordState extends ConsumerState<ChangePassword> {
  
  final _formKey = GlobalKey<FormState>();
  String? email;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.foregroundColor,
        foregroundColor: Colors.white,
      ),
      body: Container(
        margin: EdgeInsets.all(0),
        child: Form(
          key: _formKey,
          child: Column(
            spacing: 15,
            children: [
              TextFormField(
                initialValue: ref.watch(usersProvider)[0].email,
                onSaved: (newValue) {
                  email = newValue;
                },
              ),
              ElevatedButton(
                onPressed: () {
                  firebase.sendPasswordResetEmail(email: email!);
                }, 
                style: ElevatedButton.styleFrom(
                  side: BorderSide(
                    color: Colors.black,
                    width: 1.4
                  ),
                  backgroundColor: Theme.of(context).appBarTheme.foregroundColor!.withAlpha(150)
                ),
                child: Text(
                  'Send Reset Link',
                  style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Colors.white)
                )
              )
            ]
          )
        ),
      )
    );
  }
}