import 'package:flutter/services.dart';
import 'package:reservations_app/admin_screen.dart';
import 'package:reservations_app/home_screen.dart';
import 'package:reservations_app/login_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp
  ]);
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'La Fattoria Resort Reservation Services',
      theme: ThemeData.light().copyWith(
        brightness: Brightness.light,
        appBarTheme: AppBarTheme(
          foregroundColor: const Color.fromARGB(255, 54, 163, 57)
        ),
        textTheme: TextTheme(
          titleLarge: GoogleFonts.metalMania( 
            fontSize: 32
          ),
          bodyMedium: GoogleFonts.lora(
            fontSize: 26
          ),
          bodySmall: GoogleFonts.karla(
            fontSize: 20
          )
        )
      ),
      home: StreamBuilder(
        stream: FirebaseAuth.instance.authStateChanges(), 
        builder: (ctx, snapshot) {
          if(snapshot.connectionState == ConnectionState.waiting) {
            return CircularProgressIndicator(
              color: Colors.green,
              constraints: BoxConstraints.tight(Size.fromRadius(55))
            );
          }

          if(snapshot.hasData) {
            if(snapshot.requireData!.email!.startsWith('joshuambote')) {
              return AdminScreen();
            } else {
              return HomeScreen();
            }
          }
          return LoginScreen();
        }
      )
    );
  }
}
