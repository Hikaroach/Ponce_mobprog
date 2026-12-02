import 'package:flutter/material.dart';
import 'package:ponce_mobprog/widgets/post_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        // STEVE ROGERS - ASSET AVATAR, NO POST IMAGE
        PostCard(
          userName: 'Steve Rogers',
          postContent: 'I can do this all day! #AvengersAssemble',
          date: '2 hours ago',
          numOfLikes: 120,
          numOfComments: 12,
          avatarPath: 'assets/images/steve_rogers.jpg',
        ),

        // TONY STARK - ASSET AVATAR AND ASSET POST IMAGE
        PostCard(
          userName: 'Tony Stark',
          postContent:
              'I am Iron Man. #GeniusBillionairePlayboyPhilanthropist',
          date: 'December 1, 2026',
          numOfLikes: 3000,
          numOfComments: 12,
          avatarPath: 'assets/images/tony_stark.jpg',
          imagePath: 'assets/images/iron_man.jpg',
        ),

        // NATASHA ROMANOFF - NETWORK AVATAR AND NETWORK POST IMAGE
        PostCard(
          userName: 'Natasha Romanoff',
          postContent: 'Ready for the next mission!',
          date: 'Yesterday',
          numOfLikes: 850,
          numOfComments: 20,
          avatarImage: 'https://picsum.photos/seed/natasha/200/200',
          imageUrl: 'https://picsum.photos/seed/mission/800/500',
        ),
      ],
    );
  }
}