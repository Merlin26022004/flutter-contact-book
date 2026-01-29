import 'package:flutter/material.dart';

class BuildSearchBarWidget extends StatelessWidget {
  const BuildSearchBarWidget({
    super.key,
  });

  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: SizedBox(
        height: 50,
        width: 400,
        child: TextField(
          style: TextStyle(color: Colors.blueGrey),
          decoration: InputDecoration(
            filled: true,
            fillColor: Color(0xFF2A2D3C),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(60.0),
              borderSide: BorderSide.none,
            ),
            hintText: "Search contacts",
            hintStyle: TextStyle(
              height: 1,
              color: Color(0xffb2b2b2),
              fontSize: 18,
              fontWeight: FontWeight.w400,
              letterSpacing: 0.5,
            ),
            prefixIcon: Icon(Icons.search, color: Color(0xFFA9ACBB)),
            suffixIcon: Container(
              width: 80,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.mic_none, color: Color(0xFFA9ACBB)),
                  SizedBox(width: 12),
                  Icon(Icons.more_vert, color: Color(0xFFA9ACBB)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
