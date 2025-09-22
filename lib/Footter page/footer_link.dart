import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../change_notofier.dart';
import '../utilis/styles.dart';

class FooterSection extends StatefulWidget {
  final String email = "reach.scoutinfotech@gmail.com";

  const FooterSection({super.key});

  @override
  State<FooterSection> createState() => _FooterSectionState();

  static Widget _socialIcon(IconData icon, Color color) {
    return Icon(icon, color: color, size: 25);
  }
}

class _FooterSectionState extends State<FooterSection> {


  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 90),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isDesktop = constraints.maxWidth > 800;

          return isDesktop
              ? Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: _buildColumns(),
          )
              : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ..._buildColumns().map((col) => Padding(
                padding: const EdgeInsets.only(bottom: 25),
                child: col,
              )),
            ],
          );
        },
      ),
    );
  }

  // ✅ Footer columns
  List<Widget> _buildColumns() {
    return [
      // Column 1 - About
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            ProfileText.scout,
            style: TextStyle(
              color: textColors,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            ProfileText.creative,
            style: TextStyle(color: textColors, fontSize: 14),
          ),
          const SizedBox(height: 10),
          const Text(
            ProfileText.copyright,
            style: TextStyle(color: textColors, fontSize: 14),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              FooterSection._socialIcon(Icons.facebook, Colors.blue),
              const SizedBox(width: 10),
              FooterSection._socialIcon(
                  FontAwesomeIcons.instagram, Colors.redAccent),
              const SizedBox(width: 10),
              FooterSection._socialIcon(
                  FontAwesomeIcons.github, textColors),
            ],
          ),
        ],
      ),

      // Column 2 - Services
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(ProfileText.services,
              style: TextStyle(
                  color: textColors,
                  fontSize: 18,
                  fontWeight: FontWeight.bold)),
          SizedBox(height: 12),
          _FooterLink(ProfileText.appDevelopment),
          _FooterLink(ProfileText.webDesign),
          _FooterLink(ProfileText.broucher),
          _FooterLink(ProfileText.cyber),
          _FooterLink(ProfileText.webAgency),
        ],
      ),

      // Column 3 - Contact
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(ProfileText.contact,
              style: TextStyle(
                  color: textColors,
                  fontSize: 18,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),

          const Text(
            ProfileText.address,
            style: TextStyle(color: textColors, fontSize: 14),
          ),
          const SizedBox(height: 5),
          const Text(ProfileText.phoneNumber,
              style: TextStyle(
                fontSize: 14,
                  color: textColors, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          GestureDetector(
          /*  onTap: () => _launchEmail(widget.email),*/
            child: Text(
              widget.email,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black,
                fontSize: 14

              ),
            ),
          ),
          const SizedBox(height: 12),

          const Text(ProfileText.business,
              style: TextStyle(
                  color: textColors,
                  fontWeight: FontWeight.bold,
                  fontSize: 14)),
          const Text(ProfileText.time,
              style: TextStyle(color: textColors, fontSize: 14)),
        ],
      ),
    ];
  }
}

// ✅ Footer link widget
class _FooterLink extends StatelessWidget {
  final String text;
  const _FooterLink(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Text(
        text,
        style: const TextStyle(color: textColors, fontSize: 14),
      ),
    );
  }
}
