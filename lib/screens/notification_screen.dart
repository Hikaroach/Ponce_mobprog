import 'package:flutter/material.dart';
import 'package:ponce_mobprog/widgets/custom_info.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: ListView(
        children: const [
          CustomInfo(
            name: 'Tony Stark',
            post: 'Liked your post.',
            description: '2 minutes ago',
            avatarImage: 'https://picsum.photos/seed/tonyprofile/200/200',
          ),

          Divider(height: 1),

          CustomInfo(
            name: 'Steve Rogers',
            post: 'Commented on your post.',
            description: '15 minutes ago',
            avatarPath: 'assets/images/steve_rogers.jpg',
          ),

          Divider(height: 1),

          CustomInfo(
            name: 'Natasha Romanoff',
            post: 'Started following you.',
            description: '1 hour ago',
            avatarImage: 'https://picsum.photos/seed/natasha/200/200',
          ),

          Divider(height: 1),

          CustomInfo(
            name: 'Bruce Banner',
            post: 'Mentioned you in a comment.',
            description: 'Yesterday',
          ),

          Divider(height: 1),
        ],
      ),
    );
  }
}