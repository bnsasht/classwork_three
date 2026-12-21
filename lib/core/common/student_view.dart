import 'package:classwork_three/models/student_model.dart';
import 'package:material_ui/material_ui.dart';

class StudentView extends StatefulWidget {
  const new({
    super.key,
    required this.lstStudents,
  });

  final List<Student> lstStudents;

  @override
  State<StudentView> createState() => _StudentViewState();
}

class _StudentViewState extends State<StudentView> {

  void showAlertDialog(BuildContext context, Student student) {
    AlertDialog alert = AlertDialog(
      title: const Text("Delete?"),
      content: Text("Are you sure you want to delete ${student.fname} ??"),
      actions: [
        TextButton(
          child: const Text("No"),
          onPressed: () {
            Navigator.pop(context);
          }),
          TextButton(
            child: const Text("Yes"),
            onPressed: () {
              setState(() {
                widget.lstStudents.remove(student);
              });
              Navigator.pop(context);
            }),
      ],
    );
    //show the dialog
    showDialog(
      context: context, 
      builder: (BuildContext context) {
        return alert;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.separated(   
        separatorBuilder: (context, index) {
          return const Divider();
        },
        itemCount: widget.lstStudents.length,
        itemBuilder: (context, index) {
          final student = widget.lstStudents[index];   //creating student variable, for deleting
          return ListTile(
            leading: Icon(Icons.person),
            title: Text(
              '${widget.lstStudents[index].fname} ${widget.lstStudents[index].lname}'),
              subtitle: Text(widget.lstStudents[index].city),
            trailing: IconButton(
              onPressed: () {
                showAlertDialog(context, student);
              }, 
              icon: Icon(Icons.delete)
            ),
          );
        },
      ),
    );
  }
}