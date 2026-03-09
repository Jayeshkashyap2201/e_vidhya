import 'package:e_vidhya/constraints/color.dart';
import 'package:e_vidhya/constraints/size.dart';
import 'package:e_vidhya/screens/featured_screen.dart';
import 'package:e_vidhya/services/manage_students.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class BaseScreen extends StatefulWidget {
  const BaseScreen({super.key});

  @override
  State<BaseScreen> createState() => _BaseScreenState();
}

class _BaseScreenState extends State<BaseScreen> {
  int selectedIndex = 0;

  static const List<Widget>_widgetOptions = <Widget>[
    FeaturedScreen(),
    ManageStudents(),
    FeaturedScreen(),
    FeaturedScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: _widgetOptions.elementAt(selectedIndex),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: kPrimaryColor,
        backgroundColor: Colors.grey.shade300,
        elevation: 0,
        selectedFontSize: 17,
        currentIndex: selectedIndex,
        onTap: (int index){
          setState(() {
            selectedIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            activeIcon: Icon(CupertinoIcons.house_fill,size: kBottomNavigationBarItemSize,),
            icon: const Icon(CupertinoIcons.house),
            label: "home"
          ),
          BottomNavigationBarItem(
            activeIcon: Icon(CupertinoIcons.book_fill,size: kBottomNavigationBarItemSize,),
            icon: Icon(CupertinoIcons.book),
            label: "book",
          ),
          BottomNavigationBarItem(
              activeIcon: Icon(CupertinoIcons.square_pencil_fill,size: kBottomNavigationBarItemSize,),
              icon: const Icon(CupertinoIcons.square_pencil),
            label: "time"
          ),
          BottomNavigationBarItem(
            activeIcon: Icon(CupertinoIcons.star_fill,size:kBottomNavigationBarItemSize,),
            icon: const Icon(CupertinoIcons.star),
            label: "marked ",
          ),
        ],
      ),
    );
  }
}
