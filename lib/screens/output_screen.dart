import 'package:flutter/material.dart';
import 'package:flutter_application_cloned/models/student_model.dart';
import 'package:flutter_application_cloned/widgets/listview_widget.dart';

class OutputScreen extends StatefulWidget {
  const OutputScreen({super.key, required this.lstStudents});
  final List<StudentModel> lstStudents;

  @override
  State<OutputScreen> createState() => _OutputScreenState();
}

class _OutputScreenState extends State<OutputScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Output Screen")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListViewWidget(
          lstStudents: widget.lstStudents,
          onDelete: (index) {
            setState(() {
              widget.lstStudents.removeAt(index);
            });
          },
        ),
      ),
    );
  }
}
