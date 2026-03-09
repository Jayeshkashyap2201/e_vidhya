import 'package:e_vidhya/models/Unit.dart';
import 'package:e_vidhya/widgets/subject_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SubjectScreen extends StatefulWidget {
  final String subjectWithName;
  final List<Unit> subject;
  const SubjectScreen({super.key, required this.subjectWithName, required this.subject});

  @override
  State<SubjectScreen> createState() => _SubjectScreenState();
}

class _SubjectScreenState extends State<SubjectScreen> {
  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        appBar: AppBar(title: Text(widget.subjectWithName),),
        backgroundColor: Colors.white,
        body: Padding(
          padding: const EdgeInsets.all(10.0),
          child: ListView.separated(
            scrollDirection: Axis.vertical,
            itemCount: widget.subject.length,
            itemBuilder: (BuildContext context, int index) {
              return SubjectCard(name: widget.subject, index: index,);
            }, separatorBuilder: (BuildContext context, int index) {
              return SizedBox(height: 10,);
          },
          ),
        ),
      ),
    ) ;
  }
}
