import 'package:e_vidhya/constraints/color.dart';
import 'package:flutter/cupertino.dart';

class CircleButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  const CircleButton({super.key, required this.icon, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      width: 40,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: kPrimaryLight,
      ),
      child: Icon(icon, color: CupertinoColors.white,),
    );
  }
}
