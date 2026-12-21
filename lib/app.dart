import 'package:classwork_three/pages/dashboard_page.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class ClassworkThree extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DashboardPage(),
    );
  }
}