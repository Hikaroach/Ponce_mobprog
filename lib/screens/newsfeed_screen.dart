
import 'package:flutter/material.dart';
import 'package:ponce_mobprog/widgets/newsfeed_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.only(bottom: 12),
      children: const [
        NewsfeedCard(
          userName: 'Steve Rogers',
          postContent: 'I can do this all day! #AvengersAssemble',
          date: '2 hours ago',
          numOfLikes: 120,
          hasImage: false,
          avatarPath: 'assets/images/steve_rogers.jpg',
        ),

        NewsfeedCard(
          userName: 'Tony Stark',
          postContent:
              'I am Iron Man. #GeniusBillionairePlayboyPhilanthropist',
          date: 'December 1, 2026',
          numOfLikes: 3000,
          hasImage: true,
          avatarPath: 'assets/images/tony_stark.jpg',
          imagePath: 'assets/images/iron_man.jpg',
        ),

        NewsfeedCard(
          userName: 'Natasha Romanoff',
          postContent: 'Keeping things under control. #BlackWidow',
          date: 'Yesterday',
          numOfLikes: 850,
          hasImage: true,
          avatarPath: 'assets/images/natasha_romanoff.jpg',
          imagePath: 'assets/images/black_widow.jpg',
        ),

        NewsfeedCard(
          userName: 'Thor Odinson',
          postContent: 'Another glorious day! #Asgard',
          date: 'November 29, 2026',
          numOfLikes: 1500,
          hasImage: true,
          avatarPath: 'assets/images/Thor.jpg',
          imagePath: 'assets/images/Thor_odinson.jpg',
        ),
      ],
    );
  }
}
