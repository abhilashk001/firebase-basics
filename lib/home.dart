import 'package:firebase_basics/profile.dart';
import 'package:firebase_basics/seeall.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black.withOpacity(0.4),
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: CircleAvatar(
          radius: 20,
          backgroundImage: NetworkImage(
            "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRfPQREN4sZ4EzWSMTOW7PfGd4Wt6s3aoAzPw&s",
          ),
        ),
        title: Column(
          children: [
            Text(
              "Goodmorning",
              style: TextStyle(color: Colors.blueGrey, fontSize: 12),
            ),

            Text(
              "Evans mackenzie",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ],
        ),
        actions: [
          InkWell(
              onTap: (){Navigator.push(context,MaterialPageRoute(builder: (context) => Profile(),));},
            child: Icon(Icons.notification_add, color: Colors.white)),
          Icon(Icons.more_vert, color: Colors.white),
        ],
      ),

      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: NetworkImage(
              "",
            ),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.black,
                  prefixIcon: Icon(Icons.search_outlined),
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Text("Continue Watching",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 18),),
                ),
              ],
            )
            ,
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Container(height: 200,width: double.infinity,decoration: BoxDecoration(color: Colors.white,),),
            ),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(height: 30,width: 60,decoration: BoxDecoration(color: const Color.fromARGB(255, 16, 16, 16)),child: Text("all",style: TextStyle(color: Colors.white),),),
                  Spacer(),
                  
                   Container(height: 30,width: 60,decoration: BoxDecoration(color: const Color.fromARGB(255, 8, 8, 8)),child: Text("action",style: TextStyle(color: Colors.white)),),
                   Spacer(),
                   Container(height: 30,width: 60,decoration: BoxDecoration(color: const Color.fromARGB(255, 4, 4, 4)),child: Text("sci-fi",style: TextStyle(color: Colors.white)),),
                  Spacer(),
                   Container(height: 30,width: 60,decoration: BoxDecoration(color: const Color.fromARGB(255, 5, 5, 5)),child: Text("thriller",style: TextStyle(color: Colors.white)),)
                  
                  
                ],
              ),

            ),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Row(children: [
                Text("Trending now🔥",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 22),)
               , Spacer(),
               TextButton(onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context) => Seeall(),));}, child: Text("see all",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 18),))
              ],),
            ),
            ListView.builder(
        itemCount:10,
        itemBuilder: (context, index) {
          
          return Container(
         
            width: 
            double.infinity,
         
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
               boxShadow: [
          BoxShadow(color: Colors.blue[400]!, blurRadius: 1.5),
        ],
            ),
            
          );
        },
      ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Container(height: 70,decoration: BoxDecoration(color: Colors.black.withOpacity(0.2)),child: Row(children: [
          Icon(Icons.home,color: Colors.white,),Spacer(),
           Icon(Icons.explore,color: Colors.white,),Spacer(),
            Icon(Icons.library_add,color: Colors.white,),Spacer(),
             Icon(Icons.person,color: Colors.white,),Spacer(),
        ],),),
      ),
    );
  }
}
