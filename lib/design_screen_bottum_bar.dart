import 'package:awesome_bottom_bar/awesome_bottom_bar.dart';
import 'package:awesome_bottom_bar/widgets/inspired/inspired.dart';
import 'package:flutter/material.dart';
import 'design_screen_8_protflo.dart';
import 'design_screen_ist.dart';
import 'design_screen_ninth_gridview.dart';
import 'home_screen.dart';

class DesignScreenBottumBar extends StatefulWidget {
  const DesignScreenBottumBar({super.key});

  @override
  State<DesignScreenBottumBar> createState() => _DesignScreenBottumBarState();
}

class _DesignScreenBottumBarState extends State<DesignScreenBottumBar> {
  int selectedIndex = 0;

  List<Widget> screens = [
    const HomeScreen(),
    const DesignScreenIst(),
    const DesignScreenNinthGridview(),
    const DesignScreen8Protflo()
  ];
  List<TabItem> items = [
    const TabItem(icon: Icons.home, title: 'Home'),
    const TabItem(icon: Icons.person, title: 'Person'),
    const TabItem(icon: Icons.favorite, title: 'Favorite'),
    const TabItem(icon: Icons.settings, title: 'Settings')
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        leading: const Icon(Icons.menu, color: Colors.white),
        title: const Text(
          "Bottum navigation Bar",
          style: TextStyle(
            color: Colors.white,
            fontSize: 25,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      bottomNavigationBar: BottomBarInspiredOutside(
        items: items,
        backgroundColor: const Color.fromARGB(255, 245, 196, 196),
        color: Colors.black,
        colorSelected: Colors.red,
        chipStyle:
            const ChipStyle(background: Color.fromARGB(255, 83, 238, 69)),
        itemStyle: ItemStyle.circle,
        indexSelected: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },

        // bottomNavigationBar: BottomNavigationBar(
        //     items: const [
        //       BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        //       BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Person'),
        //       BottomNavigationBarItem(
        //           icon: Icon(Icons.favorite), label: 'Favorite'),
        //       BottomNavigationBarItem(
        //           icon: Icon(Icons.settings), label: 'Setting'),
        //     ],
        //     backgroundColor: Colors.white,
        //     selectedItemColor: Colors.red,
        //     unselectedItemColor: Colors.grey,
        //     currentIndex: selectedIndex,
        //     onTap: (index) {
        //       setState(() {
        //         selectedIndex = index;
        //       });
        //     }),

        //0xFF2C5555
      ),
      body: screens[selectedIndex],
    );
  }
}
