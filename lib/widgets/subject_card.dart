import 'package:e_vidhya/models/Unit.dart';
import 'package:e_vidhya/screens/detail_screen.dart';
import 'package:flutter/material.dart';

class SubjectCard extends StatelessWidget {
  final List<Unit> name;
  final int index;
  const SubjectCard({super.key, required this.name, required this.index});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>DetailScreen(name: name, index: index,)));
      },
      child: Card(
        elevation: 1.4,
        shadowColor: Colors.blue,
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child:
              // CircleAvatar(
              //   radius: 30,
              //   backgroundImage: ResizeImage(
              //     AssetImage(name[index].thumbnail),
              //     width: 128,
              //   ),
              // ),
              Text(name[index].name,softWrap: true,textAlign:TextAlign.center,style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 17),),
        ),
      ),
    );
  }
}
