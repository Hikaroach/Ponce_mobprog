
import 'package:flutter/material.dart';
import 'package:ponce_mobprog/constants.dart';

class NotificationWidget extends StatelessWidget {
  final String name;
  final String post;
  final String description;

  const NotificationWidget({
    super.key,
    required this.name,
    required this.post,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(15),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 23,
            backgroundColor: fbLightPrimary,
            child: Icon(
              Icons.person,
              color: fbDarkPrimary,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: appTextColor,
                  ),
                ),

                Text(
                  'Post: $post',
                  style: const TextStyle(
                    fontSize: 13,
                    color: appTextColor,
                  ),
                ),

                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 12,
                    color: appMutedText,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
          ),

          const Icon(
            Icons.more_horiz,
            color: appMutedText,
          ),
        ],
      ),
    );
  }
}
