import 'package:classwork_three/pages/bottom_pages/area_of_circle_page.dart';
import 'package:classwork_three/pages/bottom_pages/arithmetic_page.dart';
import 'package:classwork_three/pages/bottom_pages/simple_interest_page.dart';
import 'package:classwork_three/pages/bottom_pages/student_details_page.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatefulWidget {
  const new({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {

  int _selectedIndex = 0;

  List<Widget> lstBottomPage = [
    const ArithmeticPage(),
    const AreaOfCirclePage(),
    const SimpleInterestPage(),
    const StudentDetailsPage(),
  ];

   final List<String> titles = [
    'Arithmetic Operations',
    'Area of Circle',
    'Simple Interest',
    'Student Details',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(titles[_selectedIndex]),
        centerTitle: true,
      ),
      body: lstBottomPage[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const [
         BottomNavigationBarItem(
          icon: Icon(Icons.calculate),
          label: "Arithmetic"
          ),
          BottomNavigationBarItem(
          icon: Icon(Icons.circle_outlined),
          label: "Area of Circle"
          ),
          BottomNavigationBarItem(
          icon: Icon(Icons.percent),
          label: "Simple Interest"
          ),
          BottomNavigationBarItem(
          icon: Icon(Icons.badge),
          label: "Student Details"
          ),
        ],
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        } ,
      ),
    );
  }
}