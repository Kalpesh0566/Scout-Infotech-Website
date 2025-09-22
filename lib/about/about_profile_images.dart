import 'package:flutter/material.dart';
import 'package:profile/change_notofier.dart';

import 'package:profile/responsive/responsive.dart';

import '../utilis/styles.dart';

class AboutProfileImage extends StatelessWidget {
  const AboutProfileImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Responsive(mobile: buildColumnText(context,isMobile: true),
      desktop: buildColumnText(context,isMobile: true),
      tablet: buildColumnText(context, isMobile:false),
    );
  }

  Widget buildColumnText(BuildContext context,{required isMobile}) {
    return isMobile ? Stack(
      children: [
        Padding(
          padding: const EdgeInsets.only(top:40,left: 84,right: 84),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                ProfileText.aboutScouth,
                style: TextStyle(
                  fontSize: 22,
                  color: textColors,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Text(
                ProfileText.transforming,
                style: TextStyle(
                  fontSize: 16,
                  color: textColors,

                ),
              ),
            ],
          ),
        ),
      ],//Mobile
    ):Stack(
      children: [
        Image.asset(
          "assets/images/about_image.png",
          fit: BoxFit.cover,
          height: 400,
          width: MediaQuery.of(context).size.width,
        ),
        Positioned.fill(
          child: Container(
            color: const Color(0xff0A0B2A).withOpacity(0.1),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                ProfileText.aboutScouth,
                style: TextStyle(
                  color: textColors,
                  fontSize: 20,
                  /*fontWeight: FontWeight.bold,*/
                ),
              ),
              SizedBox(height: 10,),

              Text(
                ProfileText.transforming,
                style: TextStyle(
                  fontSize: 18,
                  color: textColors,

                ),
              ),

            ],
          ),
        ),
      ],
    );
  }
}

