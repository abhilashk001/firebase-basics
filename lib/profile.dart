import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_basics/auth_serveice.dart';
import 'package:firebase_basics/firebase_services.dart';
import 'package:firebase_basics/firestoreserveice.dart';
import 'package:flutter/material.dart';


class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder(
        stream: FirebaseFirestore.instance
            .collection("newuser")
            .doc(firestoreserveiceAuth().user!.uid)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          final data = snapshot.data!.data();

          if (data == null) {
            return Center(child: Text("no user found"));
          }

          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Name : ${data['username']??""}'),
                Text('email : ${data['email']??""}'),
                Text('uid : ${data['uid']}??""}'),
              ],
            ),
          );
        },
      ),
    );
  }
}