import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reservations_app/login_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:reservations_app/main.dart';
import 'package:transparent_image/transparent_image.dart';

final firebase = FirebaseAuth.instance;

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() {
    return _RegisterScreenState();
  }
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {

  final _formKey = GlobalKey<FormState>();
  String? fname;
  String? lname;
  String? email;
  String? password;
  bool constraints = true;
  bool hidePassword = true;
  bool isLoading = false;

  void _submit(BuildContext context) async {
    if(_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      try {
        setState(() {
          isLoading = true;
        });
        final userCredentials = await firebase.createUserWithEmailAndPassword(email: email!, password: password!);
        await FirebaseFirestore.instance.collection(
          'users'
        ).doc(userCredentials.user!.uid).set({
          'first_name' : fname,
          'last_name' : lname,
          'email' : email,
        });
        if(!context.mounted) {
          return;
        }

        Navigator.pushReplacement(context, MaterialPageRoute(builder: (ctx) => MyApp()));

      } on FirebaseAuthException catch(error) {
        if(!context.mounted) {
          return;
        }
        setState(() {
          isLoading = false;
        });

        if(error.code == "email-already-in-use") {
          //
        } else if(error.code == "invalid-email") {
          //
        } else if(error.code == "weak-password") {
          //
        }
        ScaffoldMessenger.of(context).clearSnackBars();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Theme.of(context).appBarTheme.foregroundColor,
            duration: Duration(
              seconds: 3
            ),
            content: Text(
              error.message ?? 'Authentication Failed',
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(fontSize: 20, color: Colors.white)
            )
          )
        );
      }
    }
    setState(() {
      constraints = false;
    });
    _formKey.currentState!.validate();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.foregroundColor
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          FadeInImage(placeholder: MemoryImage(kTransparentImage), image: AssetImage('assets/Images/signature_by_lafattoria_431972195_17866408050092966_3427259783874407992_n.jpg'), fit: BoxFit.cover),
          Positioned(
            top: 60,
            left: 20,
            right: 20,
            bottom: 60,
            child: Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white54,
                border: BoxBorder.all(
                  color: Colors.white,
                  width: 1.4
                ),
                borderRadius: BorderRadius.circular(10)
              ),
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    spacing: 10,
                    children: [
                      Text(
                        'La Fattoria Resort',
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(fontSize: 22, color: Colors.black)
                      ),
                      CircleAvatar(
                        backgroundColor: Colors.black,
                        backgroundImage: AssetImage('assets/Images/lafattorialogo.png'),
                        radius: 40,
                      ),
                      Container(
                        margin: EdgeInsets.only(left: 10, right: 10, top: 20, bottom: 10),
                        child: Column(
                          spacing: 43,
                          children: [
                            TextFormField(
                              keyboardType: TextInputType.text,
                              decoration: InputDecoration(
                                contentPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 10),
                                constraints: constraints ? BoxConstraints.tight(Size.fromHeight(40)) : BoxConstraints.tight(Size.fromHeight(70)),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(40),
                                  borderSide: BorderSide(
                                    width: 2,
                                    color: Colors.black45,
                                  )
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(40),
                                  borderSide: BorderSide(
                                    width: 1.3,
                                    color: Colors.black38,
                                  )
                                ),
                                label: Text(
                                  'First name',
                                  style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Colors.black38)
                                )
                              ),
                              style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Colors.black),
                              onSaved: (newValue) {
                                fname = newValue;
                              },
                              validator: (value) {
                                if(value == null || value.isEmpty || value.length > 6) {
                                  return 'Invalid First name';
                                }
                                return null;
                              },
                            ),
                            TextFormField(
                              keyboardType: TextInputType.text,
                              decoration: InputDecoration(
                                contentPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 10),
                                constraints: constraints ? BoxConstraints.tight(Size.fromHeight(40)) : BoxConstraints.tight(Size.fromHeight(70)),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(40),
                                  borderSide: BorderSide(
                                    width: 2,
                                    color: Colors.black45,
                                  )
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(40),
                                  borderSide: BorderSide(
                                    width: 1.3,
                                    color: Colors.black38,
                                  )
                                ),
                                label: Text(
                                  'Last name',
                                  style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Colors.black38)
                                )
                              ),
                              style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Colors.black),
                              onSaved: (newValue) {
                                lname = newValue;
                              },
                              validator: (value) {
                                if(value == null || value.isEmpty || value.length > 6) {
                                  return 'Invalid Last name';
                                }
                                return null;
                              },
                            ),
                            TextFormField(
                              keyboardType: TextInputType.emailAddress,
                              decoration: InputDecoration(
                                contentPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 10),
                                constraints: constraints ? BoxConstraints.tight(Size.fromHeight(40)) : BoxConstraints.tight(Size.fromHeight(70)),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(40),
                                  borderSide: BorderSide(
                                    width: 2,
                                    color: Colors.black45,
                                  )
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(40),
                                  borderSide: BorderSide(
                                    width: 1.3,
                                    color: Colors.black38,
                                  )
                                ),
                                label: Text(
                                  'Email',
                                  style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Colors.black38)
                                )
                              ),
                              style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Colors.black),
                              onSaved: (newValue) {
                                email = newValue;
                              },
                              textCapitalization: TextCapitalization.none,
                              autocorrect: false,
                              validator: (value) {
                                if(value == null || value.isEmpty || !value.contains('@')) {
                                  return "Invalid email address";
                                }
                                return null;
                              },
                            ),
                            TextFormField(
                              obscureText: hidePassword,
                              decoration: InputDecoration(
                                suffix: IconButton(
                                  onPressed: () {
                                    setState(() {
                                      if(hidePassword) {
                                        hidePassword = false;
                                      } else {
                                        hidePassword = true;
                                      }
                                    });
                                  }, 
                                  icon: Icon(
                                    hidePassword ? Icons.visibility_off : Icons.visibility,
                                    size: 22,
                                    color: Colors.black
                                  )
                                ),
                                errorStyle: Theme.of(context).textTheme.bodySmall!.copyWith(fontSize: 18, color: Colors.red),
                                contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                                constraints: constraints ? BoxConstraints.tight(Size.fromHeight(40)) : BoxConstraints.tight(Size.fromHeight(70)),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(40),
                                  borderSide: BorderSide(
                                    width: 2,
                                    color: Colors.black45,
                                  )
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(40),
                                  borderSide: BorderSide(
                                    width: 1.3,
                                    color: Colors.black38,
                                  )
                                ),
                                label: Text(
                                  'Password',
                                  style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Colors.black38)
                                ),
                              ),
                              style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Colors.black, fontSize: 18),
                              textCapitalization: TextCapitalization.none,
                              validator: (value) {
                                if(value == null || value.trim().isEmpty || value.length < 6) {
                                  return 'Wrong Password format';
                                }
                                return null;
                              },
                              onSaved: (newValue) {
                                password = newValue;
                              },
                            ),
                          ],
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.pushReplacement(context, MaterialPageRoute(builder: (ctx) => LoginScreen()));
                        },
                        child: Text(
                          'Already have an Account?',
                          style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: Colors.black, fontSize: 20, decoration: TextDecoration.underline)
                        ),
                      ),
                      ElevatedButton(
                        onPressed: isLoading ? null : () => _submit(context),
                        style: ElevatedButton.styleFrom(
                          fixedSize: Size.fromWidth(185),
                          backgroundColor: Colors.green
                        ),
                        child: isLoading ?
                        CircularProgressIndicator(color: Colors.blue, constraints: BoxConstraints.tight(Size.fromRadius(12)))
                        :
                        Text(
                          'Sign Up',
                          style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Colors.black)
                        )
                      )
                    ]
                  ),
                ),
              )
            )
          )
        ]
      )
    );
  }
}