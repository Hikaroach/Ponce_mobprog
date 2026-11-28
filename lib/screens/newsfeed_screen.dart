
import 'package:flutter/material.dart';
import 'package:ponce_mobprog/widgets/newsfeed_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        // Steve Rogers - Avatar only
        NewsfeedCard(
          userName: 'Steve Rogers',
          postContent: 'I can do this all day! #AvengersAssemble',
          date: '2 hours ago',
          numOfLikes: 10,
          hasImage: false,
          avatarPath: 'assets/images/steve_rogers.jpg',
        ),

        // Tony Stark - Avatar and post image
        NewsfeedCard(
          userName: 'Tony Stark',
          postContent:
              'I am Iron Man. #GeniusBillionairePlayboyPhilanthropist',
          date: 'December 1, 2023',
          numOfLikes: 3000,
          hasImage: true,
          avatarPath: 'assets/images/tony_stark.jpg',
          imagePath: 'assets/images/iron_man.jpg',
        ),
      ],
    );
  }
}
