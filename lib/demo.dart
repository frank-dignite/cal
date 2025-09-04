import 'package:flutter/material.dart';

class Demo extends StatefulWidget {
  const Demo({super.key});

  @override
  State<Demo> createState() => _DemoState();
}

class _DemoState extends State<Demo> {
  List<Map<String, dynamic>> students = [
    {"name": "Zulfiqar", "age": 45, "gender": "Male"},
    {"name": "Aleena", "age": 42, "gender": "Female"},
    {"name": "Nisa", "age": 40, "gender": "Female", "city": "Islamabad"},
    {"name": "Sufyan", "age": 41, "gender": "Male"},
    {"name": "Zaher", "age": 41, "gender": "Male"},
    {"name": "Zohhir", "age": 41, "gender": "Male"},
  ];
  late List<String> keys = {
    for (var student in students) ...student.keys,
  }.toList();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(keys.length, (i) {
                return Expanded(
                  child: Text(
                    keys[i].toUpperCase(),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                );
              }),
            ),
            const Divider(),
            ...List.generate(
              students.length,
              (index) => Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(keys.length, (i) {
                  String key = keys[i];
                  return Expanded(
                    child: Text(
                      students[index][key]?.toString() ?? "-",
                      textAlign: TextAlign.center,
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
