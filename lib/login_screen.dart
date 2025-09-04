import 'dart:convert';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:reservations_app/Providers/users_provider.dart';
import 'package:reservations_app/register_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:reservations_app/users.dart';
import 'package:transparent_image/transparent_image.dart';
import 'package:http/http.dart' as http;

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() {
    return _LoginScreenState();
  }
}

class _LoginScreenState extends ConsumerState<LoginScreen> {

  final _formKey = GlobalKey<FormState>();
  bool hidePassword = true;
  bool constraints = true;
  String? password;
  String? email;
  bool isLoading = false;
  File? selectedImage;
  String? imageUrl;

  void chooseAvatar() async {
    final pickedImage = await ImagePicker().pickImage(source: ImageSource.camera, imageQuality: 65, maxWidth: 150);

    if(pickedImage != null) {
      setState(() {
        selectedImage = File(pickedImage.path);
      });
    }
  }

  void submit(BuildContext context) async {
    if(_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      try {
        setState(() {
          isLoading = true;
        });
        final userCredentials = await firebase.signInWithEmailAndPassword(email: email!, password: password!);

        if(selectedImage == null) {
          return;
        }

        final url = Uri.parse('https://api.cloudinary.com/v1_1/drykalcnz/upload');

        final request = http.MultipartRequest('POST', url)
        ..fields['upload_preset'] = 'saved Images'
        ..files.add(await http.MultipartFile.fromPath('file', selectedImage!.path));
        final response = await request.send();
        if(response.statusCode >= 400) {
          return;
        }
        final responseData = await response.stream.toBytes();
        final responseString = String.fromCharCodes(responseData);
        final jsonMap = jsonDecode(responseString);

        FirebaseFirestore.instance.collection(
          'users'
        ).doc(userCredentials.user!.uid).update({
          'image_url' : jsonMap['url']
        });
        final users = await FirebaseFirestore.instance.collection(
          'users'
        ).doc(userCredentials.user!.uid).get();
        setState(() {
          ref.read(usersProvider.notifier).addUser(Users(id: userCredentials.user!.uid, name1: users.data()!['first_name'], name2: users.data()!['last_name'], email: email!, profileImage: users.data()!['image_url']));
        });

      } on FirebaseAuthException catch(error) {

        if(!context.mounted) {
          return;
        }
        setState(() {
          isLoading = false;
        });
        
        if(error.code == "invalid-email") {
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
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(fontSize: 24, color: Colors.white)
            )
          )
        );

      }
    } else {
      _formKey.currentState!.validate();
      setState(() {
        constraints = false;
      });
    }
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
            left: 40,
            right: 40,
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
                    spacing: 24,
                    children: [
                      Text(
                        selectedImage == null ? 'Upload photo' : 'La Fattoria Resort',
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(fontSize: 22, color: Colors.black)
                      ),
                      selectedImage == null ?
                      InkWell(
                        onTap: chooseAvatar,
                        child: CircleAvatar(
                          backgroundColor: Colors.black38,
                          radius: 40,
                          child: Icon(
                            Icons.camera_alt,
                            size: 22,
                            color: Colors.black
                          )
                        ),
                      )
                      :
                      InkWell(
                        onTap: chooseAvatar,
                        child: CircleAvatar(
                          backgroundColor: Colors.black,
                          radius: 40,
                          foregroundImage: FileImage(selectedImage!)
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(left: 10, right: 10, top: 20, bottom: 0),
                        child: Column(
                          spacing: 43,
                          children: [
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
                                ),
                                errorStyle: Theme.of(context).textTheme.bodySmall!.copyWith(fontSize: 18, color: Colors.red),
                              ),
                              style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Colors.black),
                              textCapitalization: TextCapitalization.none,
                              validator: (value) {
                                if(value == null || value.trim().isEmpty || !value.contains('@')) {
                                  return 'Invalid email address.';
                                }
                                return null;
                              },
                              onSaved: (newValue) {
                                email = newValue;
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
                          Navigator.pushReplacement(context, MaterialPageRoute(builder: (ctx) => RegisterScreen()));
                        },
                        child: Text(
                          'Create An Account?',
                          style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: Colors.black, fontSize: 20, decoration: TextDecoration.underline)
                        ),
                      ),
                      ElevatedButton(
                        onPressed: isLoading ? null : () => submit(context),
                        style: ElevatedButton.styleFrom(
                          fixedSize: Size.fromWidth(185),
                          backgroundColor: Colors.green
                        ),
                        child: isLoading ?
                        CircularProgressIndicator(color: Colors.blue, constraints: BoxConstraints.tight(Size.fromRadius(12)))
                        :
                        Text(
                          'Sign In',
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