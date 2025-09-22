import 'package:flutter/material.dart';
import 'controller/controller.dart';


class CustomAppDrawer extends StatelessWidget {
  const CustomAppDrawer( {super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Color(0xff00639A)),
            child: Text('Navigation', style: TextStyle(color: Colors.white)),
          ),
          DrawerItem(title: 'Home', pageIndex: 0),
          DrawerItem(title: 'Services', pageIndex: 1),
          DrawerItem(title: 'About us', pageIndex: 2),
          DrawerItem(title: 'Contact us', pageIndex: 3),
        ],
      ),
    );
  }
}

class DrawerItem extends StatelessWidget {
  final String title;
  final int pageIndex;

  const DrawerItem({
    super.key,
    required this.title,
    required this.pageIndex,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(title),
      onTap: () {
        Navigator.pop(context);
        controller.animateToPage(
          pageIndex,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeIn,
        );
      },
    );
  }
}
