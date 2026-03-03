import 'package:flutter/material.dart';

class DesignScreenNinthGridview extends StatefulWidget {
  const DesignScreenNinthGridview({super.key});

  @override
  State<DesignScreenNinthGridview> createState() =>
      _DesignScreenNinthGridviewState();
}

class _DesignScreenNinthGridviewState extends State<DesignScreenNinthGridview> {
  List<Map<String, dynamic>> data = [
    {'name': 'Bilal Abbas', 'Image': 'assets/bilal_abbas.jpeg'},
    {'name': 'Ahsan Khan', 'Image': 'assets/ahsan_khan.jpeg'},
    {'name': 'Fawad Khan', 'Image': 'assets/fawad_khan.jpeg'},
    {'name': 'Feroz Khan', 'Image': 'assets/feroz_khan.jpeg'},
    {'name': 'Imran Abbas', 'Image': 'assets/imran_abbas.jpeg'},
    {'name': 'Wahaj Ali', 'Image': 'assets/wahaj_ali.jpeg'},
  ];

  List<Color> bgColors = [
    Colors.pinkAccent,
    Colors.teal,
    Colors.amber,
    Colors.deepPurpleAccent,
    Colors.orangeAccent,
    Colors.blueAccent,
  ];

  // Dynamically pick white/black for contrast
  Color getTextColor(Color bgColor) {
    return ThemeData.estimateBrightnessForColor(bgColor) == Brightness.dark
        ? Colors.white
        : Colors.black;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 176, 255, 116),
      drawerScrimColor: const Color.fromARGB(255, 61, 25, 25),
      appBar: PreferredSize(
        preferredSize: const Size(double.infinity, 80),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.fromARGB(255, 176, 255, 116),
                Color.fromARGB(255, 61, 25, 25),
              ],
            ),
          ),
          child: const Row(
            children: [
              Icon(
                Icons.grid_view_rounded,
                size: 30,
                color: Colors.white,
              ),
              SizedBox(width: 90),
              Center(
                child: Text(
                  'Grid View',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: GridView.builder(
          itemCount: data.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 0.8,
          ),
          itemBuilder: (context, index) {
            final Color containerColor = bgColors[index % bgColors.length];
            return Container(
              decoration: BoxDecoration(
                color: containerColor,
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.grey,
                    blurRadius: 6,
                    offset: Offset(2, 4),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      data[index]['Image'],
                      height: 170,
                      width: 170,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    data[index]['name'],
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: getTextColor(containerColor),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
