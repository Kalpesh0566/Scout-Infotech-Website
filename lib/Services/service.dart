import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../Footter page/footer_link.dart';
import '../utilis/styles.dart';
import 'details_page.dart';

class Service extends StatelessWidget {
  const Service({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> items = [
      {

        'description':
            'Lorem ipsum dolor sit amet, consectetur adipiscing elit.Curabitur pretium tincidunt lacusNulla gravida orci a odio.',
        'image':'assets/images/image3.png',
        'title':'Workex',
      },
      {

        'description':
            'Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur.',
       'image':'assets/images/image3.png',
        'title':'TravelSpend',
      },
      {

        'description':
            "Ut ullamcorper, ligula eu tempor congue, eros est euismod turpis, id tincidunt sapien risus a quam. ",
        'image':'assets/images/image3.png',
        'title':'Weather',
      },
    ];

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 75),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: items.map((item) {
                  return _buildCard(
                    item['description']!,
                    item['image'],
                    item['title']
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 40),
            const Divider(
              color: Colors.grey,
              thickness: 1,
              indent: 80,
              endIndent: 80,
            ),
            const SizedBox(height: 30),
            const FooterSection(),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  Widget _buildCard( String description, String image,String title) {
    return Expanded(
      child: Container(
        // fix width so cards align neatly
        height: 480,
        margin: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(6),
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Row(
              children: [
                if (image != null) Image.network(image,height: 250,),
              ],
            ),

            SizedBox(height: 50,),
            Text(title,style: TextStyle(fontSize: 20,color: Colors.black,fontWeight: FontWeight.bold),),
            SizedBox(height: 4,),
            Text(
              description,
              textAlign: TextAlign.justify,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[800],
                height: 1.4,
              ),
            ),
            Spacer(),
            Align(
                alignment: Alignment.bottomCenter,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Spacer(),
                  Text(
                    "Find Out More",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,color: Color(0xff00639A)),
                  ),

                  SizedBox(width:10,),
                  Center(child: Icon(Icons.arrow_forward_ios_outlined,size:15,color: Color(0xff00639A),))
                ],
              )
            ),
          ],
        ),
      ),
    );
  }
}
