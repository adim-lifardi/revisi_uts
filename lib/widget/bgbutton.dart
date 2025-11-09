import 'package:flutter/material.dart';

class BgButton extends StatelessWidget {
  const BgButton({
    super.key, 
    required this.onTap,
    this.color = Colors.blue, 
    required this.buttonText,
    this.textColor = Colors.white, 
  });

  final VoidCallback onTap;
  final Color color;
  final String buttonText;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: color,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(25),
            topRight: Radius.circular(25),
          ),
        ),
        child: Text(
          buttonText,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: textColor
          ),
        ),
      ),
    );
  }
}