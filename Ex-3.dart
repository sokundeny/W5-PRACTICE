import "package:flutter/material.dart";


enum Product{
  dart,
  flutter,
  firebase,
}

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      debugShowCheckedModeBanner: false,

      home: Scaffold(
        appBar: AppBar(
          title: Text("Product"),
        ),

        body: Container(
          color: Colors.blue,
          padding: EdgeInsets.all(20),

          child: Column(

            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.stretch,

            children: [
              ProductCard(
                title: "Dart",
                describtion: "the best object language",
                product: Product.dart,
              ),

              ProductCard(
                title: "Flutter",
                describtion: "the best mobile widget library",
                product: Product.flutter,
              ),

              ProductCard(
                title: "Dart",
                describtion: "the best cloud database",
                product: Product.firebase,
              ),
            ],
            
          ),
        )
      ),
    );
  }
}

class ProductCard extends StatelessWidget {

  final String title;
  final String describtion;
  final Product product;


  const ProductCard({
    super.key, 
    required this.title, 
    required this.describtion,
    required this.product
  });

  String get image {
    switch (product) {
      case Product.dart:
        return "assets/ex3/dart.png";
      case Product.flutter:
        return "assets/ex3/flutter.png";
      case Product.firebase:
        return "assets/ex3/firebase.png";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(

      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:BorderRadius.circular(20)
      ),

      child: Column(

        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 10,
        children: [

          Image.asset(
            image,
            width: 80,
            height: 80,
          ),

          Text(title,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700
            ),
          ),

          Text(
            describtion,
            style: TextStyle(
              fontWeight: FontWeight.w200
            ),
          )

        ],
      ),
    );
  }
}