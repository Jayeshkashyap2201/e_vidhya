import 'package:e_vidhya/constraints/size.dart';
import 'package:e_vidhya/models/course.dart';
import 'package:flutter/material.dart';
class CourseCard extends StatelessWidget {
  final Course course;
  const CourseCard({super.key, required this.course});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){

      },
      child: Card(
        elevation: 1.5,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
              alignment: Alignment.topRight,
              child: Image.asset(course.thumbnail,height: kCategoryCardImageSize,),
            ),
            const SizedBox(height: 10,),
            Text(course.name),
            Text("${course.noOfUnit}",style: Theme.of(context).textTheme.bodySmall,),
          ],
        ),
      ),
    );
  }
}
