
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ponce_mobprog/constants.dart';
import 'package:ponce_mobprog/widgets/custom_text.dart';

class NewsfeedCard extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int? numOfLikes;
  final bool? hasImage;
  final String? imagePath;
  final String? avatarPath;

  const NewsfeedCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes,
    this.hasImage = false,
    this.imagePath,
    this.avatarPath,
  });

  @override
  State<NewsfeedCard> createState() => _NewsfeedCardState();
}

class _NewsfeedCardState extends State<NewsfeedCard> {
  late int likes;
  bool isLiked = false;

  @override
  void initState() {
    super.initState();
    likes = widget.numOfLikes ?? 0;
  }

  void toggleLike() {
    setState(() {
      isLiked = !isLiked;
      likes += isLiked ? 1 : -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: appCardColor,
      elevation: 2,
      margin: EdgeInsets.all(10.w),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 20.r,
                  backgroundColor: fbLightPrimary,
                  backgroundImage: widget.avatarPath != null
                      ? AssetImage(widget.avatarPath!)
                      : null,
                  child: widget.avatarPath == null
                      ? const Icon(Icons.person, color: fbDarkPrimary)
                      : null,
                ),

                SizedBox(width: 10.w),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: widget.userName,
                        fontSize: 15.sp,
                        color: appTextColor,
                        fontWeight: FontWeight.bold,
                      ),
                      Row(
                        children: [
                          CustomText(
                            text: widget.date,
                            fontSize: 11.sp,
                            color: appMutedText,
                          ),
                          SizedBox(width: 4.w),
                          Icon(
                            Icons.public,
                            size: 13.sp,
                            color: appMutedText,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.more_horiz),
                  color: appMutedText,
                ),
              ],
            ),

            SizedBox(height: 12.h),

            CustomText(
              text: widget.postContent,
              fontSize: 13.sp,
              color: appTextColor,
            ),

            SizedBox(height: 12.h),

            if (widget.hasImage == true)
              ClipRRect(
                borderRadius: BorderRadius.circular(10.r),
                child: widget.imagePath != null
                    ? Image.asset(
                        widget.imagePath!,
                        width: double.infinity,
                        height: 210.h,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return _imagePlaceholder();
                        },
                      )
                    : _imagePlaceholder(),
              ),

            SizedBox(height: 10.h),

            Row(
              children: [
                Icon(
                  Icons.favorite,
                  size: 16.sp,
                  color: fbPrimary,
                ),
                SizedBox(width: 5.w),
                Text(
                  '$likes likes',
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: appMutedText,
                  ),
                ),
                const Spacer(),
                Text(
                  '12 comments',
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: appMutedText,
                  ),
                ),
              ],
            ),

            const Divider(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                PostActionButton(
                  icon: isLiked
                      ? Icons.thumb_up
                      : Icons.thumb_up_outlined,
                  label: 'Like',
                  color: isLiked ? fbPrimary : appMutedText,
                  onPressed: toggleLike,
                ),
                PostActionButton(
                  icon: Icons.comment_outlined,
                  label: 'Comment',
                  color: fbDarkPrimary,
                  onPressed: () {},
                ),
                PostActionButton(
                  icon: Icons.share_outlined,
                  label: 'Share',
                  color: fbDarkPrimary,
                  onPressed: () {},
                ),
              ],
            ),

            const Divider(height: 20),

            Row(
              children: [
                const CircleAvatar(
                  radius: 14,
                  backgroundColor: fbLightPrimary,
                  child: Icon(
                    Icons.person,
                    size: 17,
                    color: fbDarkPrimary,
                  ),
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 9.h,
                    ),
                    decoration: BoxDecoration(
                      color: appBackground,
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Text(
                      'Write a comment...',
                      style: TextStyle(
                        fontSize: 11.sp,
                        color: appMutedText,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _imagePlaceholder() {
    return Container(
      width: double.infinity,
      height: 210.h,
      color: appBackground,
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.image_outlined,
            size: 55,
            color: fbSecondary,
          ),
          SizedBox(height: 8),
          Text(
            'No image available',
            style: TextStyle(color: appMutedText),
          ),
        ],
      ),
    );
  }
}

class PostActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onPressed;

  const PostActionButton({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, color: color, size: 18),
      label: Text(
        label,
        style: TextStyle(
          fontSize: 11.sp,
          color: color,
        ),
      ),
    );
  }
}
