import 'package:flutter/material.dart';

class Seeall extends StatefulWidget {
  const Seeall({super.key});

  @override
  State<Seeall> createState() => _SeeallState();
}

class _SeeallState extends State<Seeall> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.black,
          border: Border.all(color: Colors.white.withOpacity(0.4)),
          
          image: DecorationImage(
            image: NetworkImage(
              "",
            ),
            fit: BoxFit.cover,
            opacity: 0.8,
          ),
        ),
      
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
           
            // Title
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "Rebel Moon – Part Two:\nThe Scargiver",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            SizedBox(height: 10),

            // Info row
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "2024   •   2h 2m   •   3.9/5",
                style: TextStyle(color: Colors.white54),
              ),
            ),

            SizedBox(height: 16),

            // Buttons
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.amber,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text("Play", style: TextStyle(color: Colors.black)),
                  ),
                  SizedBox(width: 10),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      "Watch trailer",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "Storyline",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            SizedBox(height: 8),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "Kora and surviving warriors prepare to defend Veldt, "
                "their new home, alongside its people against the Realm. "
                "The warriors face their pasts, revealing their motivations "
                "before the Realm’s forces arrive to crush the growing rebellion.",
                style: TextStyle(color: Colors.white70),
              ),
            ),
            Spacer(),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Icon(Icons.home, color: Colors.amber),
                  Icon(Icons.compass_calibration_sharp, color: Colors.amber),
                  Icon(Icons.library_add, color: Colors.amber),
                  Icon(Icons.person, color: Colors.amber),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
