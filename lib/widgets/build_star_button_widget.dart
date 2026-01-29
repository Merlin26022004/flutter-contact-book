import 'package:flutter/material.dart';

class StarButton extends StatelessWidget {
  final bool isStarred;
  final ValueChanged<bool> valueChanged;

  const StarButton({
    Key? key,
    required this.isStarred,
    required this.valueChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(
        isStarred ? Icons.star : Icons.star_border,
        size: 24,
        color: isStarred ? Colors.yellowAccent : Color(0xFF10121E),
      ),
      onPressed: () {
        // Toggle the star status and update the UI
        valueChanged(!isStarred);
      },
    );
  }
}
