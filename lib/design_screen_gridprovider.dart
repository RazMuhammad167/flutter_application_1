import 'package:flutter/material.dart';
import 'fvrt.dart';
import 'multi.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class DesignScreenGridprovider extends StatefulWidget {
  const DesignScreenGridprovider({super.key});

  @override
  State<DesignScreenGridprovider> createState() =>
      _DesignScreenGridproviderState();
}

class _DesignScreenGridproviderState extends State<DesignScreenGridprovider> {
  List<Map<String, dynamic>> data = [
    {'name': 'Luffy', 'image': 'assets/ahad_raza.jpeg'},
    {'name': 'Ussop', 'image': 'assets/ahsan_khan.jpeg'},
    {'name': 'Sanji', 'image': 'assets/danish_taimor.jpeg'},
    {'name': 'Zoro', 'image': 'assets/feroz_khan.jpeg'}
  ];

  List<Color> color = [Colors.red, Colors.pink, Colors.green, Colors.cyan];

  @override
  Widget build(BuildContext context) {
    final obj = Provider.of<Multi>(context);

    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.indigo,
        appBar: AppBar(
          title: const Text("Anime Characters"),
          actions: [
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const Fvrt()),
                );
              },
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0),
                child: Icon(Icons.star),
              ),
            ),
          ],
        ),
        body: Column(
          children: [
            Container(
              height: 300,
              width: double.infinity,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/img_login_screen.jpg'),
                  fit: BoxFit.cover,
                ),
                color: Colors.pink,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(100),
                  bottomRight: Radius.circular(100),
                ),
              ),
              child: Center(
                child: Text(
                  'Anime Characters',
                  style: GoogleFonts.tangerine(
                    fontSize: 50,
                    color: Colors.pink.shade100,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                child: GridView.builder(
                  itemCount: data.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 4 / 5,
                    mainAxisSpacing: 20,
                    crossAxisSpacing: 20,
                  ),
                  itemBuilder: (context, index) {
                    final isFav = obj.favrts
                        .any((item) => item['name'] == data[index]['name']);
                    return Container(
                      color: color[index],
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Expanded(child: Image.asset(data[index]['image'])),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Text(
                                  data[index]['name'],
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold),
                                ),
                                const Spacer(),
                                InkWell(
                                  onTap: () {
                                    obj.addtofvrt(data[index]['name'],
                                        data[index]['image']);
                                  },
                                  child: Icon(
                                    isFav ? Icons.star : Icons.star_border,
                                    color: isFav ? Colors.yellow : Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
