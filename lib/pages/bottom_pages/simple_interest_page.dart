import 'package:classwork_three/models/simpleinterest_model.dart';
import 'package:classwork_three/widgets/my_button_widget.dart';
import 'package:classwork_three/widgets/my_textformfield_widget.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class SimpleInterestPage extends StatefulWidget {
  const new({super.key});

  @override
  State<SimpleInterestPage> createState() => _SimpleInterestPageState();
}

class _SimpleInterestPageState extends State<SimpleInterestPage> {

  final TextEditingController principleController = TextEditingController();
  final TextEditingController timeController = TextEditingController();
  final TextEditingController rateController = TextEditingController();

  String? result;

  final _gap = SizedBox(height: 8);

  void calculate() {
    if (!_globalKey.currentState!.validate()) return;
 
    final principal = double.parse(principleController.text.trim());
    final time = double.parse(timeController.text.trim());
     final rate = double.parse(rateController.text.trim());
 
    final SimpleinterestModel simpleinterestModel =
        SimpleinterestModel(
          principle: principal,
          time: time,
          rate: rate,
        );
 
    final answer = simpleinterestModel.calculate();
 
    setState(() {
      result = "Simple Interest : ${answer.toStringAsFixed(2)}";
    });
  }

  final _globalKey = GlobalKey<FormState>();

  @override
  void dispose() {
    principleController.dispose();
    timeController.dispose();
    rateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.amber[200],
      appBar: AppBar(
        title: Text("Simple Interest Operations"),
        centerTitle: true,
      ),
      body: Form(
        key: _globalKey,
        child: Padding(
          padding: EdgeInsets.all(8),
          child: SingleChildScrollView(
            child: Column(
              children: [
                MyTextformfieldWidget(
                  Controller: principleController, 
                  labelText: "Enter the principle", 
                  errorText: "Please enter the principle",
                ),
                _gap,
            
                MyTextformfieldWidget(
                  Controller: timeController, 
                  labelText: "Enter the time", 
                  errorText: "Please enter the time",
                ),
                _gap,
            
                MyTextformfieldWidget(
                  Controller: rateController, 
                  labelText: "Enter the rate", 
                  errorText: "Please enter the rate",
                ),
                _gap,
            
                MyButtonWidget(
                  text: "Calculate", 
                  onPressed:() => calculate() 
                ),
            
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