import 'package:flutter/material.dart';

class DesignScreenSetstateManagement extends StatefulWidget {
  const DesignScreenSetstateManagement({super.key});

  @override
  State<DesignScreenSetstateManagement> createState() =>
      _DesignScreenSetstateManagementState();
}

class _DesignScreenSetstateManagementState
    extends State<DesignScreenSetstateManagement> {
  int counter = 100;

  void _incrementCounter() {
    setState(() {
      counter += 10;
    });
  }

  void _decrementCounter() {
    setState(() {
      counter = (counter > 10) ? counter - 10 : 0; // Prevent negative sizes
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('State Management Demo'),
        backgroundColor: Colors.deepPurple,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurpleAccent,
        splashColor: const Color.fromARGB(255, 160, 154, 241),
        onPressed: _incrementCounter,
        child: const Icon(Icons.add),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FloatingActionButton(
              onPressed: _decrementCounter,
              splashColor: const Color.fromARGB(255, 240, 199, 76),
              backgroundColor: Colors.deepPurpleAccent,
              child: const Icon(
                Icons.remove,
                size: 24,
              ),
            ),
            const SizedBox(height: 20),
            Container(
              height: counter.toDouble(),
              width: counter.toDouble(),
              color: const Color.fromARGB(255, 32, 209, 132),
              alignment: Alignment.center,
              child: Text(
                '$counter',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
