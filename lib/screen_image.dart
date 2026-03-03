import 'package:flutter/material.dart';

class ScreenImage extends StatelessWidget {
  const ScreenImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text("flutter layout demo"),
        backgroundColor: Colors.blueGrey,
      ),
      body: Column(
        children: [
          Image.asset('assets/hd-wallpaper-1920x1080-images-30.jpg'),
          const Padding(
            padding: EdgeInsets.only(left: 10),
            child: Row(
              children: [
                Text(
                  'oeschinen lake Compground',
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          const Row(
            children: [
              Padding(
                padding: EdgeInsets.only(left: 20),
                child: Text(
                  'what is loram ipsum',
                  style: TextStyle(fontSize: 20),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(left: 150),
                child: Icon(
                  Icons.star,
                  color: Colors.red,
                ),
              ),
              Text('41')
            ],
          ),
          const Padding(
            padding: EdgeInsets.all(70),
            child: Row(
              children: [
                Column(
                  children: [Icon(Icons.call), Text('call')],
                ),
                SizedBox(width: 80),
                Column(
                  children: [Icon(Icons.route), Text('Route')],
                ),
                SizedBox(width: 80),
                Column(
                  children: [Icon(Icons.share), Text('Share')],
                )
              ],
            ),
          ),
          const Column(
            children: [
              Padding(
                padding: EdgeInsets.all(8.0),
                child: Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text(
                    'Loram Lake is a small, serene body of water nestled in Minnesota, offering a peaceful retreat surrounded by natural beauty. Known for its calm waters and quiet atmosphere, it’s a great spot for kayaking, fishing, or simply enjoying the outdoors. The lake is relatively secluded, making it a hidden gem for those looking to escape the crowds and connect with nature. Whether you are a local or a traveler, Loram Lake provides a refreshing slice of tranquility.',
                    textAlign: TextAlign.justify,
                    style: TextStyle(fontSize: 15),
                  ),
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}
