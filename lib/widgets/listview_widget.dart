import 'package:flutter/material.dart';
import 'package:flutter_application_cloned/models/student_model.dart';

class ListViewWidget extends StatelessWidget {
  final List<StudentModel> lstStudents;
  final Function(int index) onDelete;
  final Function(int index)? onEdit;

  const ListViewWidget({
    super.key,
    required this.lstStudents,
    required this.onDelete,
    this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    if (lstStudents.isEmpty) {
      return const Center(
        child: Text(
          "No data available",
          style: TextStyle(fontSize: 18, color: Colors.grey),
        ),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: lstStudents.length,
      itemBuilder: (context, index) {
        final student = lstStudents[index];

        return Card(
          margin: const EdgeInsets.symmetric(vertical: 8),
          child: ListTile(
            leading: CircleAvatar(child: Text(student.fname[0].toUpperCase())),
            title: Text("${student.fname} ${student.lname}"),
            subtitle: Text(student.city),
            trailing: Wrap(
              spacing: 12,
              children: [
                IconButton(
                  onPressed: () {
                    if (onEdit != null) {
                      onEdit!(index);
                    }
                  },
                  icon: const Icon(Icons.edit, color: Colors.blue),
                ),
                IconButton(
                  onPressed: () => onDelete(index),
                  icon: const Icon(Icons.delete, color: Colors.red),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
