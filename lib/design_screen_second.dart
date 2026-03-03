import 'package:flutter/material.dart';

class DesignScreenSecond extends StatelessWidget {
  const DesignScreenSecond({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Navttac',
          style: TextStyle(),
        ),
        backgroundColor: Colors.grey,
        centerTitle: true,
      ),
      body: Column(
        children: [
          Container(
            height: 350,
            width: 400,
            color: Colors.red,
            child: const Center(
              child: Text(
                '8',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.bold),
              ),
            ),
          ),
          Row(
            children: [
              Container(
                height: 270,
                width: 250,
                color: Colors.blue,
                child: const Center(
                  child: Text(
                    '5',
                    style: TextStyle(
                        fontSize: 30,
                        color: Colors.white,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              Column(
                children: [
                  Row(
                    children: [
                      Column(
                        children: [
                          Container(
                            height: 50,
                            width: 50,
                            color: Colors.green,
                            child: const Center(
                              child: Text(
                                '1',
                                style: TextStyle(
                                    fontSize: 28,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white),
                              ),
                            ),
                          ),
                          Container(
                            height: 50,
                            width: 50,
                            color: Colors.grey,
                            child: const Center(
                              child: Text(
                                '1',
                                style: TextStyle(
                                    fontSize: 28,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Container(
                        height: 100,
                        width: 110,
                        color: Colors.brown,
                        child: const Center(
                          child: Text(
                            '2',
                            style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: Colors.white),
                          ),
                        ),
                      )
                    ],
                  ),
                  Container(
                    height: 170,
                    width: 160,
                    color: Colors.purpleAccent,
                    child: const Center(
                      child: Text(
                        '3',
                        style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.white),
                      ),
                    ),
                  )
                ],
              )
            ],
          )
        ],
      ),
    );
  }
}
