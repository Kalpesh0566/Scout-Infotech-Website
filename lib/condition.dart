import 'package:flutter/material.dart';

class ConditionPage extends StatelessWidget {
  const ConditionPage({super.key});

  @override
  Widget build(BuildContext context, ) {
    final bool isMobile = MediaQuery.of(context).size.width < 600;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Terms & Conditions",
          style: TextStyle(
            fontSize: isMobile?14:16,
            color: Color(0xff00E2A1),
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(width: 10),
        Container(
          width: 1,
          height: 20,
          color: Colors.blueGrey,
        ),
        SizedBox(width: 10),
        Text(
          "Privacy Policy",
          style: TextStyle(
            fontSize: isMobile?13:16,
            color: Color(0xff00E2A1),
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(width: 10),
        Container(
          width: 1,
          height: 20,
          color: Colors.blueGrey,
        ),
        SizedBox(width: 10),
        Text(
          "Cookies Policy",
          style: TextStyle(
            fontSize: isMobile?13:16,
            color: Color(0xff00E2A1),
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
