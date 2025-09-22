import 'package:flutter/cupertino.dart';

class Responsive extends StatelessWidget {
  const Responsive({
    super.key,
    required this.mobile,
    required this.desktop,
    this.tablet,
  });

  final Widget mobile;
  final Widget desktop;
  final Widget? tablet;

  static bool isMobile(BuildContext context)=>
      MediaQuery.of(context).size.width < 380;

  static bool isTablet(BuildContext context )=>
      MediaQuery.of(context).size.width <1025 &&
          MediaQuery.of(context).size.width >=384;

  static bool isDesktop(BuildContext context)=>
      MediaQuery.of(context).size.width >= 1026;

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    if(size.width>=1026){
      return desktop;
    }else if(size.width>=384 && tablet != null){
      return tablet!;
    }else{
      mobile;
    }
    return const Placeholder();
  }
}
