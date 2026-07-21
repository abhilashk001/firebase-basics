import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseServices {
  Future<void> adddata(String title, String discrip) async {
    await FirebaseFirestore.instance.collection("todo").add({
      'title': title,
      'discription': discrip,
    });
  }
}
