import 'package:flutter/material.dart';

class ScreenDesignTaskThree extends StatelessWidget {
  const ScreenDesignTaskThree({super.key});

// This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: Column(children: [
            Container(
              height: 230,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.only(
                  bottomRight: Radius.circular(50),
                ),
                color: Colors.deepPurple,
              ),
              child: Stack(
                children: [
                  Positioned(
                    top: 80,
                    left: 0,
                    child: Container(
                      height: 100,
                      width: 300,
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(50),
                          bottomRight: Radius.circular(50),
                        ),
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const Positioned(
                      top: 115,
                      left: 20,
                      child: Text('Pakistani male actors',
                          style: TextStyle(
                              color: Colors.deepPurple,
                              fontSize: 25,
                              fontWeight: FontWeight.bold)))
                ],
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            Wrap(direction: Axis.horizontal, children: [
              Container(
                width: 170,
                height: 180,
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.grey,
                        spreadRadius: 3,
                        blurRadius: 10,
                        offset: Offset(0, 3),
                      )
                    ]),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Column(
                    children: [
                      SizedBox(
                        height: 120,
                        child: Image.asset(
                          "assets/ahad_raza.jpeg",
                          height: 100,
                          width: 200,
                          fit: BoxFit.fitWidth,
                        ),
                      ),
                      const Text('Ahad Raza',
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold)),
                      const SizedBox(
                        height: 4,
                      ),
                      const Text('Male actor',
                          style: TextStyle(
                            fontSize: 15,
                          )),
                    ],
                  ),
                ),
              ),
              const SizedBox(
                height: 200,
                width: 20,
              ),
              Container(
                width: 170,
                height: 180,
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.grey,
                        spreadRadius: 3,
                        blurRadius: 10,
                        offset: Offset(0, 3),
                      )
                    ]),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Column(
                    children: [
                      SizedBox(
                        height: 120,
                        child: Image.asset(
                          "assets/ahsan_khan.jpeg",
                          height: 100,
                          width: 200,
                          fit: BoxFit.fitWidth,
                        ),
                      ),
                      const Text('Ahsan khan',
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold)),
                      const SizedBox(
                        height: 4,
                      ),
                      const Text('Male Actor',
                          style: TextStyle(
                            fontSize: 15,
                          )),
                    ],
                  ),
                ),
              ),
              Container(
                width: 170,
                height: 180,
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.grey,
                        spreadRadius: 3,
                        blurRadius: 10,
                        offset: Offset(0, 3),
                      )
                    ]),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Column(
                    children: [
                      SizedBox(
                        height: 120,
                        child: Image.asset(
                          "assets/bilal_abbas.jpeg",
                          height: 100,
                          width: 200,
                          fit: BoxFit.fitWidth,
                        ),
                      ),
                      const Text('Bilal Abbas',
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold)),
                      const SizedBox(
                        height: 4,
                      ),
                      const Text('Male actor',
                          style: TextStyle(
                            fontSize: 15,
                          )),
                    ],
                  ),
                ),
              ),
              const SizedBox(
                height: 200,
                width: 20,
              ),
              Container(
                width: 170,
                height: 180,
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.grey,
                        spreadRadius: 3,
                        blurRadius: 10,
                        offset: Offset(0, 3),
                      )
                    ]),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Column(
                    children: [
                      SizedBox(
                        height: 120,
                        child: Image.asset(
                          "assets/danish_taimor.jpeg",
                          height: 100,
                          width: 200,
                          fit: BoxFit.fitWidth,
                        ),
                      ),
                      const Text('Danish Taimoor',
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold)),
                      const SizedBox(
                        height: 4,
                      ),
                      const Text('Male Actor',
                          style: TextStyle(
                            fontSize: 15,
                          )),
                    ],
                  ),
                ),
              ),
              Container(
                width: 170,
                height: 180,
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.grey,
                        spreadRadius: 3,
                        blurRadius: 10,
                        offset: Offset(0, 3),
                      )
                    ]),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Column(
                    children: [
                      SizedBox(
                        height: 120,
                        child: Image.asset(
                          "assets/fahad_mustafa.jpeg",
                          height: 100,
                          width: 200,
                          fit: BoxFit.fitWidth,
                        ),
                      ),
                      const Text('Fahad Mustafa',
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold)),
                      const SizedBox(
                        height: 4,
                      ),
                      const Text('Male Actor',
                          style: TextStyle(
                            fontSize: 15,
                          )),
                    ],
                  ),
                ),
              ),
              const SizedBox(
                height: 200,
                width: 20,
              ),
              Container(
                width: 170,
                height: 180,
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.grey,
                        spreadRadius: 3,
                        blurRadius: 10,
                        offset: Offset(0, 3),
                      )
                    ]),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Column(
                    children: [
                      SizedBox(
                        height: 120,
                        child: Image.asset(
                          "assets/fawad_khan.jpeg",
                          height: 100,
                          width: 200,
                          fit: BoxFit.fitWidth,
                        ),
                      ),
                      const Text('Fawad Khan',
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold)),
                      const SizedBox(
                        height: 4,
                      ),
                      const Text('Male Actor',
                          style: TextStyle(
                            fontSize: 15,
                          )),
                    ],
                  ),
                ),
              ),
            ])
          ]),
        ),
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}
