import 'package:flutter/material.dart';

class BuildCreateContactWidget extends StatelessWidget {
  const BuildCreateContactWidget({
    super.key,
  });

  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height / 15,
      width: MediaQuery.of(context).size.width,
      child: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.person_add_alt,
              color: Color(0xFFB5C5FF),
              size: 25,
            ),
            SizedBox(width: 10.0),
            Text(
              "Create new contact",
              style: TextStyle(color: Color(0xFFB5C5FF), fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}
