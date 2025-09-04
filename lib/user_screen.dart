import 'package:flutter/material.dart';

class StudentPage extends StatefulWidget {
  @override
  State<StudentPage> createState() => _StudentPageState();
}

class _StudentPageState extends State<StudentPage> {
  List<Map<String, dynamic>> students = [
    {"name": "Zulfiqar", "age": 45, "gender": "Male"},
    {"name": "Aleena", "age": 42, "gender": "Female"},
    {"name": "Nisa", "age": 40, "gender": "Female"},
    {"name": "Sufyan", "age": 41, "gender": "Male"},
    {"name": "zaher", "age": 41, "gender": "Male"},
    {"name": "zohhir", "age": 41, "gender": "Male"},
  ];

  String selectedFilter = "All";
  List<Map<String, dynamic>> filteredList = [];

  @override
  void initState() {
    super.initState();
    filteredList = students;
  }

  void applyFilter() {
    List<Map<String, dynamic>> tempList = [];

    if (selectedFilter == "All") {
      tempList = students;
    } else {
      for (int i = 0; i < students.length; i++) {
        if (students[i]['gender'] == selectedFilter) {
          tempList.add(students[i]);
        }
      }
    }
    setState(() {
      filteredList = tempList;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Students Data", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.deepOrange,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            DropdownButton<String>(
              value: selectedFilter,
              items: [
                "All",
                "Male",
                "Female",
              ].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
              onChanged: (value) {
                selectedFilter = value ?? "All";
                applyFilter();
              },
            ),
            SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: filteredList.length,
                itemBuilder: (context, i) {
                  final student = filteredList[i];
                  return Card(
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.deepOrange,
                        child: Text(
                          student['name'][0].toUpperCase(),
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                      title: Text(
                        student['name'],
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(
                        "Age: ${student['age']} | Gender: ${student['gender']}",
                        style: TextStyle(fontSize: 14),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
