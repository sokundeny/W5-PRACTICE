import "package:flutter/material.dart";

enum WeatherType{
  cloudy,
  sunny,
  sunnyCloudy,
  veryCloudy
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
          backgroundColor: Colors.lightBlue,
          title: Align( 
            alignment: Alignment.centerRight,
            child: Icon(
              Icons.menu_sharp,
              size: 32,
              color: Colors.white,
            ),
          ),
        ),

        body:SingleChildScrollView(
           child: Padding(
            padding: EdgeInsetsGeometry.all(20),
            child: Column(

              spacing: 20,

              children: [

                CustomCard(
                  city: "Phnom Pehn", 
                  min: 10.0, 
                  max: 30.0, 
                  curTemperrature: 12.2, 
                  type:WeatherType.cloudy,
                ),

                CustomCard(
                  city: "Paris", 
                  min: 10.0, 
                  max: 40.0, 
                  curTemperrature: 22.2, 
                  type:WeatherType.sunnyCloudy,
                  startColor: Colors.green,
                  endColor: Colors.greenAccent,
                ),

                CustomCard(
                  city: "Rome", 
                  min: 10.0, 
                  max: 40.0, 
                  curTemperrature: 45.2, 
                  type:WeatherType.sunny,
                  startColor: Colors.red,
                  endColor: Colors.redAccent,
                ),

                CustomCard(
                  city: "Toulouse", 
                  min: 10.0, 
                  max: 40.0, 
                  curTemperrature: 45.2, 
                  type:WeatherType.veryCloudy,
                  startColor: Colors.orange,
                  endColor: Colors.orangeAccent,
                ),

              ],
            )
          )
        )
      )
    );
  }
}

class CustomCard extends StatelessWidget {

  final String city;
  final double min;
  final double max;
  final double curTemperrature;
  final WeatherType type;
  final Color startColor;
  final Color endColor;


  const CustomCard({
    super.key, 
    required this.city,
    required this.min, 
    required this.max,
    required this.curTemperrature,
    required this.type,
    this.startColor=Colors.blueAccent,
    this.endColor=Colors.lightBlueAccent,
  });

  String get image{
    switch(type){
      case WeatherType.cloudy:
        return "assets/ex4/cloudy.png";
      case WeatherType.sunny:
        return "assets/ex4/sunny.png";
      case WeatherType.sunnyCloudy:
        return "assets/ex4/sunnyCloudy.png";
      case WeatherType.veryCloudy:
        return "assets/ex4/veryCloudy.png";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            spreadRadius: 2,
            blurRadius: 10,
            offset: Offset(10, 10),
          ),
        ],
        borderRadius: BorderRadius.circular(20),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          children: [
            Container(
              height: 180,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [startColor, endColor]),
              ),
            ),

            Positioned(
              top: 0,
              right: -80,
              child: Container(
                width: 300,
                height: 180,
                decoration: BoxDecoration(
                  color: startColor.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(100),
                ),
              ),
            ),


            Container(
              height: 180,
              padding:
                  const EdgeInsets.only(left: 30, right: 30, top: 30, bottom: 50),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(100),
                    ),
                    clipBehavior: Clip.hardEdge,
                    child: Image.asset(
                      image,
                      width: 100,
                      height: 100,
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(city,
                            style:
                                const TextStyle(color: Colors.white, fontSize: 32)),
                        Text("Min $min°C",
                            style: const TextStyle(color: Colors.white)),
                        Text("Max $max°C",
                            style: const TextStyle(color: Colors.white)),
                      ],
                    ),
                  ),
                  Text(
                    "$curTemperrature °C",
                    style: const TextStyle(
                        fontSize: 48,
                        color: Colors.white,
                        fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }


}