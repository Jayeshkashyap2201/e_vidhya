import 'package:e_vidhya/models/subject.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../widgets/course_container.dart';
import '../widgets/custom_icon_buttom.dart';

class CourseScreen extends StatefulWidget {
  const CourseScreen({super.key});
  @override
  State<CourseScreen> createState() => _CourseScreenState();
}
class _CourseScreenState extends State<CourseScreen> {
  List<String>subject = [
    "physicsUnits12",
    "physicsUnits11",
    "chemistryUnits12",
    "chemistryUnits11",
    "mathUnits12",
    "mathUnits11",
    "bioUnits12",
    "bioUnits11",
  ];
  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        body: Hero(
          tag: "see_all",
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20,vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IntrinsicHeight(
                  child: Stack(
                    children: [
                      Align(
                        alignment: Alignment.center,
                        child: Text("All Subjects",textAlign:TextAlign.center,style: Theme.of(context).textTheme.displayMedium?.copyWith(fontSize: 25)),
                      ),
                      Positioned(
                        left: 0,
                        height: 30,
                        width: 30,
                        child: CustomIconButton(height: 40, width: 40, onTap:()=>Navigator.pop(context), child: Icon(CupertinoIcons.back))
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 15,),
                Expanded(
                  child: ListView.separated(
                    itemCount: subjectName.length,
                    itemBuilder: (_, index){
                      return CourseContainer(subject: subjectName[index], subjectWithClass: subject[index],);
                    },
                    separatorBuilder: (context, _){
                      return const SizedBox(height: 10,);
                    },
                  ),
                ),
              ],
            ),
            ),
          ),
        ),
      ) ,
    );
  }
}
