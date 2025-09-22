import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../Footter page/footer_link.dart';
import 'home_card.dart';
import '../navigation/navogation_button_list.dart';
// Make sure you import the file if needed

class PortfolioHome extends StatelessWidget {
  const PortfolioHome({super.key});

  @override
  Widget build(BuildContext context) {
    return
           SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const HomeCard(),
              Divider(
                color: Colors.grey,
                thickness: 1,
                indent: 84,
                endIndent: 84,
              ),
              SizedBox(height:30,),
              FooterSection(),
              SizedBox(height:40,)
            ],
          ),


    );
  }
}
