import 'package:e_vidhya/models/subject.dart';
import 'package:e_vidhya/screens/subject_screen.dart';
import 'package:flutter/material.dart';
import '../models/Unit.dart';
import '../models/subject.dart';

class CourseContainer extends StatelessWidget {
  final Subject subject;
  final String subjectWithClass;
  const CourseContainer({super.key, required this.subject, required this.subjectWithClass});

  @override
  Widget build(BuildContext context) {
    Map<String,List<Unit>>subjectSelected = {
      "physicsUnits12" : physicsUnits12,
      "physicsUnits11" : physicsUnits11,
      "chemistryUnits12" : chemistryUnits12,
      "chemistryUnits11" : chemistryUnits11,
      "mathUnits12" : mathUnits12,
      "mathUnits11" : mathUnits11,
      "bioUnits12" : biologyUnits12,
      "bioUnits11" : biologyUnits11,
    };
    return
      GestureDetector(
        onTap: (){
          Navigator.push(context, MaterialPageRoute(builder: (context)=>SubjectScreen(subjectWithName: subjectWithClass, subject: subjectSelected[subjectWithClass] ??[],)));
        },
        child: Card(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(40),
                child: Image.asset(subject.thumbnail,height: 90,),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    children: [
                      Center(child: Text(subject.subjectName,style: Theme.of(context).textTheme.bodyLarge,)),
                      Center(child: Text(subject.className,style: Theme.of(context).textTheme.bodyMedium,)),
                    ],
                  ),
                )
              ),
            ],
          ),
        ),
      );
  }
}
