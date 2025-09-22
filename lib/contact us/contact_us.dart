import 'package:flutter/material.dart';

import '../Footter page/footer_link.dart';

import '../change_notofier.dart';
import '../condition.dart';
import 'contact_home_page.dart';

class ContactsPage extends StatelessWidget {
  const ContactsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return
      SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const ContactHomePage(),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment:CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 40),
                  Divider(color: Colors.grey, thickness: 1, indent: 80, endIndent: 80),
                  SizedBox(height: 30),
                  FooterSection(),
                  SizedBox(height: 30,),


                ]

              ),
            )
          ],
        )
    );
  }
}
