import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:profile/change_notofier.dart';

import '../utilis/styles.dart';

class AboutStatmentPage extends StatelessWidget {
  const AboutStatmentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 92),
      child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
        children: [
         Text(
           ProfileText.mission,
           style: TextStyle( color:textColors, fontSize: 22,fontWeight: FontWeight.bold),
         ),
         SizedBox(height: 4,),
        SizedBox(
          width: 400,
         child:  Text(
            ProfileText.missionPragraph,
           textAlign: TextAlign.justify,
            style: TextStyle(fontSize: 16,  color:textColors),
          ),
        ),


          SizedBox(height: 30,),
          ElevatedButton(onPressed: (){},style: ElevatedButton.styleFrom(
              foregroundColor:Colors.white,
              backgroundColor: Color(0xff00639A),
              padding: EdgeInsets.symmetric(vertical: 20,horizontal: 30)
          ), child: Text(ProfileText.getInTouch))
        ],
      ),
    );
  }
}
