import 'package:flutter/material.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("My Hobbie"),),
        body: Container(
          padding: EdgeInsets.all(40),
          decoration: BoxDecoration(
            color: Colors.grey
          ),
          child: Column(
            spacing: 20,
            children: [
              CustomCard(
                title: "Travelling",
                color: Colors.green,
                icon: Icon(
                  Icons.travel_explore,
                  color: Colors.white,
                  size: 24,
                ),
              ),
               CustomCard(
                title: "Skating",
                color: Colors.blueGrey,
                icon: Icon(
                  Icons.skateboarding,
                  color: Colors.white,
                  size: 24,
                ),
              ),
            ],
          ),
        ),
      )
    );
  }
}

class CustomCard extends StatelessWidget {

  final String title;
  final Icon icon;
  final Color color;

  const CustomCard({
    required this.title,
    required this.icon,
    this.color=Colors.blue,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 30,vertical: 20),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20)
      ),
      child: Center(
        child: Row(
          spacing: 20,
          children: [
            icon,
            Text(title,
              style: TextStyle(
                color: Colors.white,
                fontSize: 20
              ),
            )
          ],
        ),
      )
    );
  }
}
