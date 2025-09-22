import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../Footter page/footer_link.dart';
import 'about_profile_images.dart';

import 'about_page.dart';

import 'about_statment.dart';

class AboutProfile extends StatelessWidget {
  const AboutProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AboutProfileImage(),
          SizedBox(height: 50),
          Row(children: [Spacer(), AboutStatmentPage()]),

          SizedBox(height: 50),
          WhyWorkWithUsPage(),
          SizedBox(height: 40),
          Divider(color: Colors.grey, thickness: 1, indent: 80, endIndent: 80),
          SizedBox(height: 30),
          FooterSection(),
          SizedBox(height: 40,)
        ],
      ),
    );
  }
}
