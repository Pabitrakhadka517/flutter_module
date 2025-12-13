import 'package:flutter/material.dart';
import 'package:flutter_application_cloned/models/student_model.dart';
import 'package:flutter_application_cloned/screens/output_screen.dart';
import 'package:flutter_application_cloned/widgets/listview_widget.dart';

class ListViewScreen extends StatefulWidget {
  const ListViewScreen({super.key});

  @override
  State<ListViewScreen> createState() => _ListViewScreenState();
}

class _ListViewScreenState extends State<ListViewScreen> {
  final _formKey = GlobalKey<FormState>();
  final _fnameController = TextEditingController();
  final _lnameController = TextEditingController();
  String? _selectedCity;

  final List<StudentModel> lstStudents = [];

  final List<String> cities = ["Chitwan", "Kathmandu", "Pokhara"];

  @override
  void dispose() {
    _fnameController.dispose();
    _lnameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("ListView")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _fnameController,
                    style: TextStyle(fontFamily: 'openSans-Italic'),
                    decoration: const InputDecoration(
                      labelText: "First Name",
                      prefixIcon: Icon(Icons.person),
                    ),
                    validator: (value) =>
                        value!.isEmpty ? "Enter first name" : null,
                  ),
                  const SizedBox(height: 20),
                  TextFormField(
                    controller: _lnameController,
                    decoration: const InputDecoration(
                      labelText: "Last Name",
                      prefixIcon: Icon(Icons.person_outline),
                    ),
                    validator: (value) =>
                        value!.isEmpty ? "Enter last name" : null,
                  ),
                  const SizedBox(height: 20),
                  DropdownButtonFormField(
                    decoration: const InputDecoration(
                      labelText: "City",
                      prefixIcon: Icon(Icons.location_city),
                    ),
                    value: _selectedCity,
                    items: cities
                        .map(
                          (city) =>
                              DropdownMenuItem(value: city, child: Text(city)),
                        )
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedCity = value.toString();
                      });
                    },
                    validator: (value) =>
                        value == null ? "Select a city" : null,
                  ),
                  const SizedBox(height: 30),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              final student = StudentModel(
                                fname: _fnameController.text,
                                lname: _lnameController.text,
                                city: _selectedCity!,
                              );

                              setState(() {
                                lstStudents.add(student);
                              });

                              _fnameController.clear();
                              _lnameController.clear();
                              _selectedCity = null;
                            }
                          },
                          child: const Text("Add Student"),
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    OutputScreen(lstStudents: lstStudents),
                              ),
                            );
                          },
                          child: const Text("View Students"),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            /// widget listview here
            ListViewWidget(
              lstStudents: lstStudents,
              onDelete: (index) {
                setState(() {
                  lstStudents.removeAt(index);
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
