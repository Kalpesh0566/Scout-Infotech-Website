import 'package:flutter/material.dart';
import 'package:profile/home_card/portfolio_home.dart';


import '../about/about_profile.dart';

import '../contact us/contact_us.dart';
import 'main_page.dart';
import '../Services/service.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MainPage(
      pages: [
        PortfolioHome (),
        Service(),
        AboutProfile(),
        ContactsPage(),
      ],
    );
  }
}
