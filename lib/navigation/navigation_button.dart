import 'package:flutter/material.dart';

class NavigationTextButton extends StatelessWidget {
  final VoidCallback onTap;
  final String text;
  final Color textcolor;
  final FontWeight fontweight;

  const NavigationTextButton(
      {super.key,
        required this.onTap,
        required this.text,
        required this.textcolor,
        this.fontweight = FontWeight.normal,
      });

  @override
  Widget build(BuildContext context) {
    return
      TextButton(
      onPressed: onTap,
      child: Text(text,

          style: Theme.of(context).textTheme.labelMedium!.copyWith(
              fontSize: 18, color: textcolor,
          fontWeight: fontweight)),
    );
  }
}
