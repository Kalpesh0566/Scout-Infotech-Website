import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:profile/change_notofier.dart';
import 'package:profile/utilis/styles.dart';

class HomeCard extends StatelessWidget {
  const HomeCard({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isMobile = constraints.maxWidth < 600;
        return Container(
          padding: const EdgeInsets.only(right: 85,top: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                ProfileText.boldText,
                style: TextStyle(
                  fontSize: isMobile ? 16 : 20,
                  color: textColors,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 2,),
              Text(
                ProfileText.welcome,
                style: TextStyle(
                  fontSize: isMobile ? 16 : 16,
                    fontFamily: 'OpenSans',
                    color:textColors

                ),
              ),
              const SizedBox(height: 30),
              Text(
                ProfileText.aboueme,
                style: TextStyle(
                  fontSize: isMobile ? 14 : 16,
                    fontFamily: 'OpenSans',
                  color:textColors
                ),
              ),
              const SizedBox(height: 50),
              Text(
                ProfileText.aboutTitle,
                style: TextStyle(
                  fontSize: isMobile ? 14 : 20,
                  color:textColors,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 15),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: ProfileText.aboutDetails
                    .map(
                      (detail) => Padding(
                    padding: const EdgeInsets.only(bottom: 6.0),
                    child: Text(
                      detail,
                      style: TextStyle(
                        fontSize: isMobile ? 14 : 16,
                          color:textColors,
                      ),
                    ),
                  ),
                )
                    .toList(),
              ),
              const SizedBox(height: 30),
            ],
          ),
        );
      },
    );
  }
}
