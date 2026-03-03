import 'package:flutter/material.dart';

class DesignScreenMultiButttons extends StatefulWidget {
  const DesignScreenMultiButttons({super.key});

  @override
  State<DesignScreenMultiButttons> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<DesignScreenMultiButttons> {
  var selectedRadio = 'Male'; // step 1 vasriable
  bool isChecked = false;
  bool isON = false;

  var isSeleceted = 'Male';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          //step 2
          RadioListTile(
            value: 'Male',
            groupValue: selectedRadio,
            onChanged: (value) {
              setState(() {
                selectedRadio = value!;
              });
            },
            title: const Text('Male'),
          ),
          RadioListTile(
            value: 'Female',
            groupValue: selectedRadio,
            onChanged: (value) {
              setState(() {
                selectedRadio = value!;
              });
            },
            title: const Text('Female'),
          ),

          CheckboxListTile(
            value: isChecked,
            onChanged: (value) {
              setState(() {
                isChecked = value!;
              });
            },
            title: const Text('Remember me '),
          ),

          Switch(
            value: isON,
            onChanged: (value) {
              setState(() {
                isON = value;
              });
            },
            activeColor: Colors.pink,
            hoverColor: Colors.blue,
          ),

          DropdownButton<String>(
              value: isSeleceted,
              items: ['Male', 'Female', 'Others']
                  .map((item) =>
                      DropdownMenuItem(value: item, child: Text(item)))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  isSeleceted = value!;
                });
              })
        ],
      ),
    );
  }
}
