import 'package:flutter/material.dart';
import '../controller/controller.dart';
import '../utilis/styles.dart';
import 'navigation_button.dart'; // your custom button widget

class NavigationButtonList extends StatefulWidget {
  const NavigationButtonList({super.key});

  @override
  State<NavigationButtonList> createState() => _NavigationButtonListState();
}

class _NavigationButtonListState extends State<NavigationButtonList> {
  int currentIndex=0;

  void onItemTapped(int index) {
    setState(() {
      currentIndex= index;
    });

    controller.animateToPage(
      index,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        NavigationTextButton(
          text: "Home",
          textcolor: textColors,
          fontweight: currentIndex==0?FontWeight.bold:FontWeight.w400,

     onTap: () => onItemTapped(0),

        ),
SizedBox(width: 70,),
        NavigationTextButton(
          text: "Services",
          textcolor:textColors,
          onTap: () => onItemTapped(1),
          fontweight: currentIndex==1?FontWeight.bold:FontWeight.w400,
        ),
        SizedBox(width: 70,),
        NavigationTextButton(
          text: "About us",
          textcolor: textColors,
          onTap: () => onItemTapped(2),
          fontweight: currentIndex==2?FontWeight.bold:FontWeight.w400,
        ),
        SizedBox(width: 70,),
        NavigationTextButton(
          text: "Contact us",
          textcolor:textColors,
          onTap: () => onItemTapped(3),
          fontweight: currentIndex==3?FontWeight.bold:FontWeight.w400,
        ),
        SizedBox(width: 48,),
      ],
    );
  }
}
