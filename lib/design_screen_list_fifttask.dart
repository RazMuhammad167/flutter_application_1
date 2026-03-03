import 'package:flutter/material.dart';

class DesignScreenListFifttask extends StatelessWidget {
  DesignScreenListFifttask({super.key});

  final List<Map<String, String>> contacts = const [
    {"name": "Ahmed Khan", "phone": "+92 300 1234567"},
    {"name": "Noor khan ", "phone": "+92 345 1234567"},
    {"name": "Hassan Ali", "phone": "+92 321 1234567"},
    {"name": "Safi khan", "phone": "+92 312 1234567"},
    {"name": "Usman Tariq", "phone": "+92 333 1234567"},
    {"name": "Saeed Jan", "phone": "+92 301 1234567"},
    {"name": "Bilal Ahmed", "phone": "+92 334 1234567"},
    {"name": "Iqbal Awaise", "phone": "+92 334 1234567"},
  ];

  final List<Color> avatarColors = [
    const Color(0xFFEF5350), // Red
    const Color(0xFFAB47BC), // Purple
    const Color(0xFF42A5F5), // Blue
    const Color(0xFF26A69A), // Teal
    const Color(0xFF66BB6A), // Green
    const Color(0xFFFFCA28), // Amber
    const Color(0xFFFF7043), // Orange
    const Color(0xFF8D6E63), // Brown
  ];

  final List<Color> cardColors = [
    const Color(0xFFFFEBEE), // Light Red
    const Color(0xFFF3E5F5), // Light Purple
    const Color(0xFFE3F2FD), // Light Blue
    const Color(0xFFE0F2F1), // Light Teal
    const Color(0xFFE8F5E9), // Light Green
    const Color(0xFFFFF8E1), // Light Amber
    const Color(0xFFFFF3E0), // Light Orange
    const Color(0xFFD7CCC8), // Light Brown
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(0xFFF2F2F2),
        appBar: AppBar(
          backgroundColor: const Color.fromARGB(255, 250, 236, 188),
          elevation: 4,
          centerTitle: true,
          title: const Text(
            '🇵🇰 My Contacts List',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          child: ListView.builder(
            itemCount: contacts.length,
            itemBuilder: (context, index) {
              final contact = contacts[index];
              final avatarColor = avatarColors[index % avatarColors.length];
              final cardColor = cardColors[index % cardColors.length];

              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Container(
                  decoration: BoxDecoration(
                    color: cardColor,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: avatarColor.withOpacity(0.2),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    leading: CircleAvatar(
                      radius: 28,
                      backgroundColor: avatarColor,
                      child: const Icon(Icons.person,
                          color: Colors.white, size: 26),
                    ),
                    title: Text(
                      contact["name"]!,
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        color: avatarColor.darken(0.2),
                      ),
                    ),
                    subtitle: Text(
                      contact["phone"]!,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[800],
                      ),
                    ),
                    trailing: Icon(Icons.call, color: avatarColor, size: 26),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('📞 Calling ${contact["name"]}...'),
                        ),
                      );
                    },
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

// Extension to darken a color slightly
extension ColorShade on Color {
  Color darken([double amount = .1]) {
    final hsl = HSLColor.fromColor(this);
    final hslDark = hsl.withLightness((hsl.lightness - amount).clamp(0.0, 1.0));
    return hslDark.toColor();
  }
}
