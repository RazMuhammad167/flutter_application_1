import 'package:flutter/material.dart';
import 'package:flutter_application_1/provider/counter_provider.dart';
import 'package:provider/provider.dart';

class DesignScreenStateManagementProvider extends StatelessWidget {
  const DesignScreenStateManagementProvider({super.key});

  @override
  Widget build(BuildContext context) {
    final counterProvider = Provider.of<CounterProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Provider State Management'),
        backgroundColor: Colors.deepPurple,
      ),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 40),
            Center(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                height: counterProvider.counter.toDouble(),
                width: counterProvider.counter.toDouble(),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 32, 209, 132),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: Text(
                  '${counterProvider.counter}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  FloatingActionButton(
                    onPressed: counterProvider.decrement,
                    splashColor: const Color.fromARGB(255, 240, 199, 76),
                    backgroundColor: Colors.deepPurpleAccent,
                    child: const Icon(Icons.remove),
                  ),
                  FloatingActionButton(
                    onPressed: counterProvider.increment,
                    splashColor: const Color.fromARGB(255, 160, 154, 241),
                    backgroundColor: Colors.deepPurpleAccent,
                    child: const Icon(Icons.add),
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
