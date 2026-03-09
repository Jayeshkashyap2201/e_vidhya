import 'package:e_vidhya/constraints/color.dart';
import 'package:e_vidhya/screens/course_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/course.dart';
import '../widgets/course_card.dart';
import '../widgets/circle_button.dart';
import '../widgets/search_field.dart';

class FeaturedScreen extends StatefulWidget {
  const FeaturedScreen({super.key});

  @override
  State<FeaturedScreen> createState() => _FeaturedScreenState();
}

class _FeaturedScreenState extends State<FeaturedScreen> {
  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: Column(
          children: [
            AppBar(),
            Expanded(child: Body()),
          ],
        ),
    )
    );
  }
}
class AppBar extends StatelessWidget {
  const AppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 50,left: 20,right: 20),
      height: 225.0,
      width: double.infinity,
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
        gradient: LinearGradient(
          colors: [
            Color(0xff134e5e),
            Color(0xff1f3c88),
          ],
          begin: Alignment.topLeft,
          end: Alignment.topRight,
        ),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Hello, \nGood Morning",style: Theme.of(context).textTheme.titleLarge,),
              CircleButton(
                icon: CupertinoIcons.bell_fill,
                onPressed: (){},
              )
            ],
          ),
          const SizedBox(height: 20,),
          const SearchField(),
        ],
      ),
    );
  }
}

class Body extends StatelessWidget {
  const Body({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(left: 20,right: 20,top: 10),
            child: Row(
              children: [
                Text("Explore Categories",style: Theme.of(context).textTheme.bodyLarge),
                Expanded(child: Container()),
                Hero(
                  tag: "see_all",
                  child: TextButton(
                    onPressed: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>CourseScreen()));
                    },
                    child: Text("See all",style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: kPrimaryColor),),
                  ),
                ),
      
              ],
            ),
          ),
          GridView.builder(
            shrinkWrap: true,
            itemCount: courseList.length,
            padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 8),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.8,
              crossAxisSpacing: 20,
              mainAxisSpacing: 24,
            ),
            itemBuilder: (BuildContext context, int index) {
              return CourseCard(course: courseList[index]);
            },)
        ],
      ),
    );
  }
}
