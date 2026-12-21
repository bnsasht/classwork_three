import 'package:classwork_three/core/common/student_view.dart';
import 'package:classwork_three/models/student_model.dart';
import 'package:classwork_three/widgets/my_textformfield_widget.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class StudentDetailsPage extends StatefulWidget {
  const new({super.key});

  @override
  State<StudentDetailsPage> createState() => _StudentDetailsPageState();
}

class _StudentDetailsPageState extends State<StudentDetailsPage> {
  final _gap = const SizedBox(height: 10);
  
  final items = [
    DropdownMenuItem(value: ('Kathmandu'), child: Text("Kathmandu")),
    DropdownMenuItem(value: ('Pokhara'), child: Text("Pokhara")),
    DropdownMenuItem(value: ('Chitwan'), child: Text("Chitwan")),
  ];

  List<Student> lstStudents = [];

  String ? selectedCity ; 

  //controllers
  final _fnamecontroller = TextEditingController();
  final _lnamecontroller = TextEditingController();
  
  @override
  void dispose() {
    _fnamecontroller.dispose();
    _lnamecontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green[100],

      body: Padding(
        padding: EdgeInsets.all(15),
        child: Column(
          children: [
            MyTextformfieldWidget(
              Controller: _fnamecontroller, 
              labelText: "Enter the first name", 
              errorText: "Please enter the first name"
            ),
            _gap,

            MyTextformfieldWidget(
              Controller: _lnamecontroller, 
              labelText: "Enter the last name", 
              errorText: "Please enter the last name"
            ),
            _gap,

            DropdownButtonFormField(
              items: items, 
              onChanged: (value) {
                setState(() {
                  selectedCity = value;
                });
              },
              decoration: InputDecoration(
                labelText: "Select city",
                border: OutlineInputBorder(),
              ),
            ),
            _gap,

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Student student = Student(
                    fname: _fnamecontroller.text.trim(), 
                    lname: _lnamecontroller.text.trim(), 
                    city: selectedCity!,
                    );
                    setState(() {
                      lstStudents.add(student);
                    });

                },
                child: const Text("Add student")),
            ),
            _gap,
            
            //display student details in list view
            lstStudents.isEmpty 
              ? Text("No data") 
              : StudentView(lstStudents: lstStudents)
          ],
        ),
      ),
    );
  }
}