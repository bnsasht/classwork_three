import 'package:material_ui/material_ui.dart';

class MyTextformfieldWidget extends StatelessWidget {
  const new({
    super.key,
    required this.Controller,
    required this.labelText,
    required this.errorText,
  });

  final TextEditingController Controller;
  final String labelText;
  final String errorText;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: Controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: labelText,
        border: OutlineInputBorder(),
      ),
      validator: (value) {
        if (value==null || value.isEmpty){
          return errorText;
        }
        return null;
      },
    );
  }
}