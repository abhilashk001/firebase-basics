import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';

class NewService {
  Future<void> addData(String name,String rating,double price)async{
try{
  await FirebaseFirestore.instance.collection("items").add({
    "name":name,
    "rating":rating,
    "price":price,
    'CreatedAt':FieldValue.serverTimestamp(),
  });
}catch(e){log(e.toString());}
  }
}