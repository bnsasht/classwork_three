import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class AreaOfCirclePage extends StatefulWidget {
  const new({super.key});

  @override
  State<AreaOfCirclePage> createState() => _AreaOfCirclePageState();
}

class _AreaOfCirclePageState extends State<AreaOfCirclePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("area"),
      ),
    );
  }
}