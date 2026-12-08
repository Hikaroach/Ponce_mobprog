
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ponce_mobprog/constants.dart';
import 'package:ponce_mobprog/screens/detail_screen.dart';
import 'package:ponce_mobprog/widgets/custom_text.dart';

class PostCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int? numOfLikes;
  final int? numOfComments;

  final String? avatarImage;
  final String? avatarPath;
  final String? imagePath;
  final String? imageUrl;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes,
    this.numOfComments = 0,
    this.avatarImage,
    this.avatarPath,
    this.imagePath,
    this.imageUrl,
  });

  Widget _buildImage({
    String? assetPath,
    String? networkUrl,
    double? width,
    double? height,
    IconData fallbackIcon = Icons.person,
  }) {
    if (assetPath != null && assetPath.trim().isNotEmpty) {
      return Image.asset(
        assetPath,
        width: width,
        height: height,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return _imageFallback(width, height, fallbackIcon);
        },
      );
    }

    if (networkUrl != null && networkUrl.trim().isNotEmpty) {
      return Image.network(
        networkUrl,
        width: width,
        height: height,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return _imageFallback(width, height, fallbackIcon);
        },
      );
    }

    return _imageFallback(width, height, fallbackIcon);
  }

  Widget _imageFallback(
    double? width,
    double? height,
    IconData icon,
  ) {
    return Container(
      width: width,
      height: height,
      color: Colors.grey.shade200,
      alignment: Alignment.center,
      child: Icon(icon, size: 35, color: Colors.grey),
    );
  }

  void _openDetailScreen(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(
          userName: userName,
          postContent: postContent,
          date: date,
          numOfLikes: numOfLikes ?? 0,
          numOfComments: numOfComments ?? 0,
          avatarPath: avatarPath,
          avatarImage: avatarImage,
          imagePath: imagePath,
          imageUrl: imageUrl,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      margin: EdgeInsets.all(ScreenUtil().setWidth(10)),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => _openDetailScreen(context),
        child: Padding(
          padding: EdgeInsets.all(ScreenUtil().setWidth(12)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  ClipOval(
                    child: _buildImage(
                      assetPath: avatarPath,
                      networkUrl: avatarImage,
                      width: 40,
                      height: 40,
                    ),
                  ),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: userName,
                          fontSize: ScreenUtil().setSp(14),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        Row(
                          children: [
                            CustomText(
                              text: date,
                              fontSize: ScreenUtil().setSp(11),
                              color: Colors.grey,
                            ),
                            const SizedBox(width: 5),
                            const Icon(
                              Icons.public,
                              size: 13,
                              color: Colors.grey,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.more_horiz, color: Colors.grey),
                ],
              ),

              SizedBox(height: ScreenUtil().setHeight(15)),

              CustomText(
                text: postContent,
                fontSize: ScreenUtil().setSp(13),
                color: Colors.black,
              ),

              SizedBox(height: ScreenUtil().setHeight(12)),

              if ((imagePath != null && imagePath!.trim().isNotEmpty) ||
                  (imageUrl != null && imageUrl!.trim().isNotEmpty))
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: _buildImage(
                    assetPath: imagePath,
                    networkUrl: imageUrl,
                    width: double.infinity,
                    height: 250,
                    fallbackIcon: Icons.image,
                  ),
                )
              else
                Container(
                  width: double.infinity,
                  height: 45,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.image_not_supported,
                        size: 16,
                        color: Colors.grey,
                      ),
                      SizedBox(width: 6),
                      Text(
                        'No image attached',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),

              SizedBox(height: ScreenUtil().setHeight(10)),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.favorite,
                        color: fbPrimary,
                        size: 16,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        '${numOfLikes ?? 0} likes',
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    '${numOfComments ?? 0} comments',
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),

              const Divider(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  PostActionButton(
                    icon: Icons.thumb_up_alt_outlined,
                    label: 'Like',
                    color: fbDarkPrimary,
                  ),
                  PostActionButton(
                    icon: Icons.comment_outlined,
                    label: 'Comment',
                    color: fbDarkPrimary,
                  ),
                  PostActionButton(
                    icon: Icons.share_outlined,
                    label: 'Share',
                    color: fbDarkPrimary,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PostActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const PostActionButton({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: () {},
      icon: Icon(icon, color: color, size: 18),
      label: Text(
        label,
        style: TextStyle(
          fontSize: ScreenUtil().setSp(11),
          color: color,
        ),
      ),
    );
  }
}
