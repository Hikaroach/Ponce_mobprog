
import 'package:flutter/material.dart';
import 'package:ponce_mobprog/constants.dart';
import 'package:ponce_mobprog/widgets/notification.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: appBackground,
      child: ListView(
        children: const [
          NotificationWidget(
            name: 'Tony Stark',
            post: 'I am Iron Man.',
            description: 'Tony liked your post. 5 minutes ago',
          ),

          Divider(height: 1),

          NotificationWidget(
            name: 'Steve Rogers',
            post: 'I can do this all day!',
            description: 'Steve commented on your post. 20 minutes ago',
          ),

          Divider(height: 1),

          NotificationWidget(
            name: 'Natasha Romanoff',
            post: 'Keeping things under control.',
            description: 'Natasha mentioned you in a comment. 1 hour ago',
          ),

          Divider(height: 1),

          NotificationWidget(
            name: 'Thor Odinson',
            post: 'Another glorious day!',
            description: 'Thor liked your photo. Yesterday',
          ),

          Divider(height: 1),
        ],
      ),
    );
  }
}
