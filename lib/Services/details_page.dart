import 'package:flutter/material.dart';

import '../utilis/styles.dart';

class DetailsPage extends StatelessWidget {
  final String title;
  final String imagePath;

  const DetailsPage({super.key, required this.title, required this.imagePath});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0EBF2F5),
      appBar: AppBar(
        backgroundColor: const Color(0xff0EBF2F5),
        iconTheme: const IconThemeData(color: Colors.black),
        title: Center(
          child: Text(
            title,
            style: const TextStyle( color: textColors,),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20,horizontal: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(imagePath, height: 400),
            const SizedBox(height: 20),
           SizedBox(
             width: 600,
             child:  Padding(
               padding: const EdgeInsets.symmetric(vertical: 20),
               child: Text(
                 Description(title),
                 textAlign: TextAlign.justify,
                 style: const TextStyle( color: textColors, fontSize: 16),
               ),
             ),
           )
          ],
        ),
      ),
    );
  }

  /// 🔸 Dynamic content based on app title
  String Description(String title) {
    switch (title) {
      case "Jobsy":
        return "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum. Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam. Eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo. Nemo enim ipsam voluptatem quia voluptas sit aspernatur aut odit aut fugit, sed quia consequuntur magni dolores. Eos qui ratione voluptatem sequi nesciunt, neque porro quisquam est qui dolorem ipsum quia dolor sit amet. Consectetur adipisci velit, sed quia non numquam eius modi tempora incidunt ut labore et dolore magnam aliquam. Quaerat voluptatem ut enim ad minima veniam quis nostrum exercitationem ullam corporis suscipit laboriosam. Nisi ut aliquid ex ea commodi consequatur, quis autem vel eum iure reprehenderit qui in ea voluptate velit. Esse quam nihil molestiae consequatur, vel illum qui dolorem eum fugiat quo voluptas nulla pariatur.";
        case "PodStream":
        return "PodStream is a modern podcast streaming app that allows users to listen to shows anytime and anywhere.The interface is designed with a clean and simple layout, making it easy to navigate.At the top, the “Trending Podcasts” section highlights the most popular and current shows.Each podcast card contains a thumbnail image along with a play button for quick access.The duration of each podcast is clearly displayed, such as 20 minutes or 25 minutes.Users can start playing their favorite episodes instantly without going through extra steps.PodStream uses colorful cards that make the user interface visually appealing.Each card has a distinct color scheme to differentiate between podcast categories.\nThe inclusion of animated characters makes the app look more engaging and friendly.Below the trending section, there is a “Recommended for you” area.This section provides personalized podcast suggestions based on user interests.The recommended section also features thumbnails, titles, and episode details for easy browsing.The app bar includes the PodStream logo, reinforcing the brand identity.In the top right corner, there is an expand arrow icon, likely for navigation or fullscreen options.The background uses a dark purple shade that contrasts well with the colorful podcast cards.The design follows a modern and minimalist approach for a premium feel.";
      case "Yammi":
        return "Yammi delivers delicious meals from your favorite restaurants. Order now!";
      case "Enduro":
        return "Enduro is your ultimate fitness tracker for outdoor sports, biking, and more.";
      default:
        return "This app is under development.";
    }
  }
}
