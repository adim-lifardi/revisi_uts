import 'package:flutter/material.dart';

class BgScreen extends StatelessWidget {
  const BgScreen({
    super.key, 
    required this.child,  
  });

  final Widget child; 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(
          color: Colors.white,
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          Image.asset(
            'images/bg1.png',
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                color: Colors.blue.shade100,
                child: const Center(
                  child: Text(
                    'Failed to load background image',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              );
            },
          ),
          // Positioned(
          //   top: 40,
          //   right: 0,
          //   left: 0,
          //   child: Center(
          //      child: Image.asset(
          //     'images/logo1.png',
          //     height: 100,
          //     width: 100,
          //   ),
          //   ),
          // ),
          SafeArea(child: child),
        ],
      ),
    );
  }
}