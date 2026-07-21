import 'package:firebase_basics/proj/new_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class Data extends StatefulWidget {
  const Data({super.key});

  @override
  State<Data> createState() => _DataState();
}

class _DataState extends State<Data> {
  final name_controller=TextEditingController();
  final price_controller=TextEditingController();
  double rate = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 80,
            width: 100,
            decoration: BoxDecoration(color: Colors.white),
          ),
          TextButton(
            onPressed: () {},
            child: Text(
              "Add image",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
                fontSize: 22,
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(13.0),
            child: TextFormField(
              controller: name_controller,
              decoration: InputDecoration(
                fillColor: Colors.white,
                filled: true,
                hint: Text("Product_name"),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(13.0),
            child: TextFormField(
              controller: price_controller,
              decoration: InputDecoration(
                fillColor: Colors.white,
                filled: true,
                hint: Text("price in ₹"),
              ),
            ),
          ),

          RatingBar.builder(
            
            initialRating: 3,
            minRating: 1,
            allowHalfRating: true,
            itemCount: 5,
            itemBuilder: (context, _) => Icon(Icons.star, color: Colors.amber),
            onRatingUpdate: (rating) {
              rate = rating;
            },
          ),
          TextButton(
            onPressed: () async{
              Navigator.pop(context);
              if(name_controller.text.isNotEmpty && price_controller.text.isNotEmpty){
                await NewService().addData(name_controller.text, rate.toStringAsFixed(2),double.parse( price_controller.text));
              }
            },
            child: Text(
              "save data",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 24,
                fontStyle: FontStyle.italic,
                color: Colors.amber,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
