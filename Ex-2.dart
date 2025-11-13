import "package:flutter/material.dart";

enum Position{
  left,
  right
}

enum ButtonType {
  primary,
  secondary,
  disabled,
}

extension ButtonTypeColor on ButtonType {
  Color get color {
    switch (this) {
      case ButtonType.primary:
        return Colors.blue;
      case ButtonType.secondary:
        return Colors.green;
      case ButtonType.disabled:
        return Colors.grey;
    }
  }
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
      home: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomButton(
              label: "Submit",
              icon: const Icon(Icons.send, color: Colors.white),
              type: ButtonType.primary,
            ),

            const SizedBox(height: 16),

            CustomButton(
              label: "Confirm",
              icon: const Icon(Icons.timer, color: Colors.white),
              type: ButtonType.secondary,
              position: Position.right,
            ),

            const SizedBox(height: 16),

            CustomButton(
              label: "Account",
              icon: const Icon(Icons.add_chart, color: Colors.white),
              type: ButtonType.disabled,
            ),
          ],
        ),
    );
  }
}

class CustomButton extends StatelessWidget {

  final String label;
  final Icon icon;
  final Position position;
  final ButtonType type;


  const CustomButton({super.key,required this.label,required this.icon,this.position=Position.left,this.type=ButtonType.primary});

  @override
  Widget build(BuildContext context) {
    final color=type.color;
    return ElevatedButton(
      onPressed: type==ButtonType.disabled ? null : () {},
      style: ElevatedButton.styleFrom(
        minimumSize: Size(500,1),
        backgroundColor: color,
        padding: EdgeInsets.symmetric(vertical: 20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: position == Position.left
            ? [icon, const SizedBox(width: 8), Text(label)]
            : [Text(label), const SizedBox(width: 8), icon],
      ),
    );
  }
}