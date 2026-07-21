import 'package:firebase_basics/firebase_options.dart';
import 'package:firebase_basics/hwui.dart';
import 'package:firebase_basics/login.dart';
import 'package:firebase_basics/profile.dart';
import 'package:firebase_basics/proj/new.dart';
import 'package:firebase_basics/seeall.dart';
import 'package:firebase_basics/todo.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      title: 'Flutter Demo',
      theme: ThemeData(
        
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      debugShowCheckedModeBanner: false,
      home:Login()
    );
  }
}



 
