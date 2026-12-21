import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class SimpleInterestPage extends StatefulWidget {
  const new({super.key});

  @override
  State<SimpleInterestPage> createState() => _SimpleInterestPageState();
}

class _SimpleInterestPageState extends State<SimpleInterestPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("simple"),
      ),
    );
  }
}