import 'package:flutter/material.dart';
import '../controller/controller.dart';
import '../drawer.dart';
import '../navigation/navogation_button_list.dart'; // ✅ Drawer wala code

class MainPage extends StatefulWidget {
  final List<Widget> pages;

  const MainPage({super.key, required this.pages});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 800; // ✅ breakpoint

    return Scaffold(
      backgroundColor: const Color(0xffEBF2F5),
      appBar: AppBar(
        backgroundColor: const Color(0xffEBF2F5),
        toolbarHeight: 100,
        title: Padding(
          padding: const EdgeInsets.only(top: 30, left: 70, right: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Image.network(
                "assets/images/CompanyLogo.jpeg",
                height: 60,
                fit: BoxFit.contain,
              ),
              if (!isMobile) const NavigationButtonList(),
            ],
          ),
        ),
        actions: [
          if (isMobile)
            Builder(
              builder: (context) => IconButton(
                icon: const Icon(Icons.menu, color: Colors.white, size: 32),
                onPressed: () => Scaffold.of(context).openEndDrawer(),
              ),
            ),
        ],
      ),
      endDrawer: isMobile ? const CustomAppDrawer() : null,
      body: PageView(controller: controller, children: widget.pages),
    );
  }
}
