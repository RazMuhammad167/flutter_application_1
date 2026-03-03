import 'package:flutter/material.dart';

class DesignScreenTabbar extends StatefulWidget {
  const DesignScreenTabbar({super.key});

  @override
  State<DesignScreenTabbar> createState() => _TabbarState();
}

class _TabbarState extends State<DesignScreenTabbar>
    with TickerProviderStateMixin {
  late TabController _controller; // <-- correctly declared as late

  @override
  void initState() {
    super.initState();
    _controller = TabController(length: 3, vsync: this); // <-- initialized once
  }

  @override
  void dispose() {
    _controller.dispose(); // <-- properly disposed
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            const Center(
              child: Text(
                'Hello TabBar',
                style: TextStyle(fontSize: 35, color: Colors.amber),
              ),
            ),
            Container(
              color: Colors.green,
              child: TabBar(
                controller: _controller, // <-- using the shared controller
                labelColor: Colors.white,
                unselectedLabelColor: Colors.black,
                tabs: const [
                  Tab(icon: Icon(Icons.home), text: 'Home'),
                  Tab(icon: Icon(Icons.person_2_outlined), text: 'Person'),
                  Tab(
                      icon: Icon(Icons.favorite_border_outlined),
                      text: 'Heart'),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                controller: _controller, // <-- same controller
                children: const [
                  Center(child: Text('Home Content')),
                  Center(child: Text('Person Content')),
                  Center(child: Text('Heart Content')),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
