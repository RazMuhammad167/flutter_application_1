import 'package:flutter/material.dart';

class DesignScreenOverlayDesign extends StatefulWidget {
  const DesignScreenOverlayDesign({super.key});

  @override
  State<DesignScreenOverlayDesign> createState() =>
      _DesignScreenOverlayDesignState();
}

class _DesignScreenOverlayDesignState extends State<DesignScreenOverlayDesign> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
      ),
      body: Stack(
        children: [
          Container(
            height: 700,
            width: double.infinity,
            color: Colors.red,
          ),
          Container(
            height: 500,
            width: double.infinity,
            color: Colors.amber,
          ),
          Container(
            height: 300,
            width: double.infinity,
            color: Colors.blue,
          ),
          Positioned(
            top: 18,
            // left: 20,
            right: 70,
            // bottom: 20,
            child: Container(
              height: 200,
              width: double.infinity,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.pink,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
