import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        home: Scaffold(
          appBar: AppBar(
            centerTitle: true,
            title: Text(
              "Online Food Ordering",
              style: TextStyle(
                color: Colors.white70,
                fontWeight: FontWeight.bold,
              ),
            ),
            backgroundColor: Color(0xFF7D2319),
          ),
          body: Center(
            child: Padding(
              padding: EdgeInsetsGeometry.all(25),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 25,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 12,
                    children: [
                      GestureDetector(
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Pizza ordered successfully"))
                          );
                        },
                        child: Image.network(""),
                      ),
                      Text(
                        "Pizza",
                        style: TextStyle(
                          fontSize: 18,
                        ),
                      ),
                      Text("Rs. 400"),
                      ],
                    ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 12,
                    children: [
                      GestureDetector(
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Fried Rice ordered successfully"))
                          );
                        },
                        child: Image.asset("img_1.png"),
                      ),
                      Text(
                        "Fried Rice",
                        style: TextStyle(
                          fontSize: 18,
                        ),
                      ),
                      Text("Rs. 250"),
                    ],
                  )
                  ],
                ),
            )
          )
        ),
    );
  }
}