import 'package:classwork_three/models/arithmetic_model.dart';
import 'package:classwork_three/widgets/my_button_widget.dart';
import 'package:classwork_three/widgets/my_textformfield_widget.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class ArithmeticPage extends StatefulWidget {
  const new({super.key});

  @override
  State<ArithmeticPage> createState() => _ArithmeticPageState();
}

class _ArithmeticPageState extends State<ArithmeticPage> {

  //controllers
  final TextEditingController firstController = TextEditingController();
  final TextEditingController secondController = TextEditingController();
  String? result;

  final _gap = SizedBox(height: 8);

  void calculate(String operator){
  if (!_globalKey.currentState!.validate()) return;
               
  final first = double.parse(firstController.text.trim());
  final second = double.parse(secondController.text.trim());
  
  final ArithmeticModel arithmeticModel = ArithmeticModel(
  first: first,
  second: second,
  );
  final answer = arithmeticModel.calculate(operator);
  setState((){
  if (answer == null){
    result = operator == "/" ? "Cannot divide by zero" : "Unknown operator";  //operation ma 0 halda
  }else{
    result = "$answer";
  }
  });
              
  }

//key
final _globalKey = GlobalKey<FormState>();

//dispose
@override
  void dispose() {
    firstController.dispose();
    secondController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[100],
      
      body: Form(
        key: _globalKey,
        child: Padding(
          padding: EdgeInsets.all(8),
          child: SingleChildScrollView(
            child: Column(
              children: [
                MyTextformfieldWidget(
                  Controller: firstController,
                  errorText: "Please enter the first number",
                  labelText: "Enter the first number",
                  keyboardType: TextInputType.number,
                ),
                _gap,
            
                MyTextformfieldWidget(
                  Controller: secondController,
                  errorText: "Please enter the second number",
                  labelText: "Enter the second number",
                  keyboardType: TextInputType.number,
                ),
            
                MyButtonWidget(
                  text:"Add",
                 onPressed:() => calculate('+')
                ),
                MyButtonWidget(
                  text: "Subtract", 
                  onPressed: () => calculate('-')
                ),
                MyButtonWidget(
                  text: "Multiply", 
                  onPressed: () => calculate('*')
                ),
                MyButtonWidget(
                  text: "Divide", 
                  onPressed: () => calculate('/')
                ),

                Text(" $result", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
              ],
            ),
          ),
        ),
      ),
    );
  }
}



