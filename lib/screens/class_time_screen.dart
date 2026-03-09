import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ClassTimeScreen extends StatefulWidget {
  const ClassTimeScreen({super.key});

  @override
  State<ClassTimeScreen> createState() => _ClassTimeScreenState();
}

class _ClassTimeScreenState extends State<ClassTimeScreen> {
  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(

      ),
    );
  }
}
