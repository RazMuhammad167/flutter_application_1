import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DesignScreen8Protflo extends StatelessWidget {
  const DesignScreen8Protflo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE7FFCC),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 229, 254, 171),
        centerTitle: true,
        title: Text(
          'Portfolio',
          style: GoogleFonts.aladin(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        leading: const Icon(
          Icons.arrow_back,
          color: Colors.black,
        ),
        actions: const [
          Icon(Icons.favorite_border_outlined, color: Colors.black),
          SizedBox(width: 10),
          Padding(
            padding: EdgeInsets.only(right: 10),
            child: Icon(Icons.more_vert_outlined),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(6),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.teal.shade50,
            borderRadius: BorderRadius.circular(30),
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 12,
                offset: Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            children: [
              const CircleAvatar(
                maxRadius: 100,
                foregroundImage: AssetImage('assets/fahad_mustafa.jpeg'),
              ),
              const SizedBox(height: 20),

              // Profile Info Container
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.lightBlue.shade50,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text(
                      'Raz Muhammad',
                      style: GoogleFonts.pacifico(
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Mobile Application Developer\nAndroid and Flutter',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.pacifico(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'A Mobile Application developer specializes in building cross-platform mobile applications using the Flutter framework and Dart language. Also experienced with Java & Kotlin for native Android development.',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.lato(
                        fontSize: 20,
                        letterSpacing: 0.5,
                        color: Colors.black87,
                      ),
                    )
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // Company Name Container
              Container(
                height: 50,
                width: 250,
                decoration: BoxDecoration(
                  color: Colors.purple.shade100,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: Text(
                    'Encoder Bytes',
                    style: GoogleFonts.fahkwang(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // Social Icons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _socialIcon(Icons.telegram_sharp, Colors.deepOrange.shade100),
                  _socialIcon(Icons.phone_android, Colors.amber.shade100),
                  _socialIcon(Icons.facebook_sharp, Colors.cyan.shade100),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Reusable social icon widget with color
  Widget _socialIcon(IconData icon, Color bgColor) {
    return Container(
      height: 70,
      width: 70,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: bgColor,
        boxShadow: const [
          BoxShadow(spreadRadius: 2, blurRadius: 6, color: Colors.black12),
        ],
      ),
      child: Center(
        child: Icon(icon, size: 36, color: Colors.black87),
      ),
    );
  }
}
