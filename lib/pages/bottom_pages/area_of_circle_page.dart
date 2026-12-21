import 'package:classwork_three/models/areaofcircle_model.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:classwork_three/widgets/my_button_widget.dart';
import 'package:classwork_three/widgets/my_textformfield_widget.dart';
 
class AreaOfCirclePage extends StatefulWidget {
  const new({super.key});
 
  @override
  State<AreaOfCirclePage> createState() => _AreaOfCirclePageState();
}
 
class _AreaOfCirclePageState extends State<AreaOfCirclePage> {
  final TextEditingController radiusController = TextEditingController();
 
  String? result;   
 
  final gap = SizedBox(height: 8);
 
  void calculate() {
    if (!_globalKey.currentState!.validate()) return;
 
    final radius = double.parse(radiusController.text.trim());
 
    final AreaofcircleModel areaofcircleModel =
        AreaofcircleModel(radius: radius);
 
    final answer = areaofcircleModel.calculate();
 
    setState(() {
      result = "Area : ${answer.toStringAsFixed(2)}";
    });
  }
 
  final _globalKey = GlobalKey<FormState>();
 
  @override
  void dispose() { 
    radiusController.dispose();
    super.dispose();
  }
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink[50],
 
      body: Form(
        key: _globalKey,
        child: Padding(
          padding: EdgeInsets.all(8),
          child: SingleChildScrollView(
            child: Column(
              children: [
                MyTextformfieldWidget(
                  Controller: radiusController,
                  labelText: "Enter radius",
                  errorText: "Please enter radius",
                  keyboardType: TextInputType.number,
                ),
 
                gap,
 
                MyButtonWidget(
                  text: "Calculate Area",
                  onPressed: () => calculate(),
                ),
 
                gap,
 
                Text(
                  "$result",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}