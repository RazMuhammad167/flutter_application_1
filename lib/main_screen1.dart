import 'package:flutter/material.dart';
import 'package:flutter_application_1/provider/model_class.dart';
import 'package:flutter_application_1/screen_design_task_three.dart';
import 'package:flutter_application_1/screen_image.dart';
import 'package:google_fonts/google_fonts.dart';
import 'design_login_screen_task_forth.dart';
import 'design_screen_8_protflo.dart';
import 'design_screen_bottum_bar.dart';
import 'design_screen_gridprovider.dart';
import 'design_screen_ist.dart';
import 'design_screen_list_fifttask.dart';
import 'design_screen_multi_butttons.dart';
import 'design_screen_multi_provider.dart';
import 'design_screen_ninth_gridview.dart';
import 'design_screen_overlay_design.dart';
import 'design_screen_second.dart';
import 'design_screen_setstate_management.dart';
import 'design_screen_state_management_provider.dart';
import 'design_screen_tabbar.dart';
import 'home_screen.dart';

class MainScreen1 extends StatefulWidget {
  const MainScreen1({super.key});

  @override
  State<MainScreen1> createState() => _MainScreen1State();
}

class _MainScreen1State extends State<MainScreen1> {
  @override
  Widget build(BuildContext context) {
    // ignore: unused_local_variable
    Product sampleProduct = Product(
      id: '1',
      title: 'Sample Product',
      price: 49.99,
    );
    final List<Map<String, dynamic>> screens = [
      {'title': '1st Screen', 'widget': const DesignScreenIst()},
      {'title': '2nd Screen', 'widget': const DesignScreenSecond()},
      {'title': '3rd Screen', 'widget': const ScreenDesignTaskThree()},
      {'title': '4th Screen', 'widget': const DesignLoginScreenTaskForth()},
      {'title': '5th Screen', 'widget': DesignScreenListFifttask()},
      {'title': '6th Screen', 'widget': const HomeScreen()},
      {'title': '7th Screen', 'widget': const ScreenImage()},
      {'title': '8th Screen', 'widget': const DesignScreen8Protflo()},
      {'title': '9th Screen', 'widget': const DesignScreenNinthGridview()},
      {'title': '10th Screen', 'widget': const DesignScreenBottumBar()},
      {'title': '11th Screen', 'widget': const DesignScreenOverlayDesign()},
      {'title': '12th Screen', 'widget': const DesignScreenTabbar()},
      {'title': '13th Screen', 'widget': const DesignScreenMultiButttons()},
      {
        'title': '14th Screen',
        'widget': const DesignScreenSetstateManagement(),
      },
      {
        'title': '15th Screen',
        'widget': const DesignScreenStateManagementProvider(),
      },
      {'title': '16th Screen', 'widget': const DesignScreenMultiProvider()},
      {'title': '17th Screen', 'widget': const DesignScreenGridprovider()},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Navigate to Other Screens'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: GridView.builder(
          itemCount: screens.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 3 / 1,
          ),
          itemBuilder: (context, index) {
            final item = screens[index];
            return ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                padding: const EdgeInsets.all(8),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => item['widget']),
                );
              },
              child: Text(
                item['title'],
                textAlign: TextAlign.center,
                style: GoogleFonts.padauk(
                  fontSize: 20,
                  fontWeight: FontWeight.normal,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
