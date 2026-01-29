import 'package:flutter/material.dart';

class BuildTextButtonWidget extends StatelessWidget {
  const BuildTextButtonWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: ButtonStyle(
        backgroundColor: MaterialStateProperty.all<Color>(Color(0xFFB5C5FF)),
      ),
      onPressed: () {
        // Add your onPressed function here
      },
      child: SizedBox(
        width: 40,
        height: 50,
        child: Icon(Icons.dialpad_outlined, color: Colors.black54),
      ),
    );
  }
}
