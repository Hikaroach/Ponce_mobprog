
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ponce_mobprog/constants.dart';
import 'package:ponce_mobprog/widgets/custom_info.dart';

class DetailScreen extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final int numOfComments;
  final String? avatarPath;
  final String? avatarImage;
  final String? imagePath;
  final String? imageUrl;

  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.numOfComments = 0,
    this.avatarPath,
    this.avatarImage,
    this.imagePath,
    this.imageUrl,
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int likes;
  bool isLiked = false;

  @override
  void initState() {
    super.initState();
    likes = widget.numOfLikes;
  }

  Widget _buildPostImage() {
    if (widget.imagePath != null && widget.imagePath!.isNotEmpty) {
      return Image.asset(
        widget.imagePath!,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return _imageFallback();
        },
      );
    }

    if (widget.imageUrl != null && widget.imageUrl!.isNotEmpty) {
      return Image.network(
        widget.imageUrl!,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return _imageFallback();
        },
      );
    }

    return _imageFallback();
  }

  Widget _imageFallback() {
    return Container(
      height: 220.h,
      width: double.infinity,
      color: Colors.grey.shade200,
      child: const Icon(
        Icons.image_not_supported,
        size: 45,
        color: Colors.grey,
      ),
    );
  }

  void _toggleLike() {
    setState(() {
      if (isLiked) {
        likes--;
        isLiked = false;
      } else {
        likes++;
        isLiked = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
        title: Text(
          widget.userName,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView(
        children: [
          if ((widget.imagePath != null &&
                  widget.imagePath!.isNotEmpty) ||
              (widget.imageUrl != null &&
                  widget.imageUrl!.isNotEmpty))
            _buildPostImage(),

          Padding(
            padding: EdgeInsets.all(15.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomInfo(
                  name: widget.userName,
                  post: widget.date,
                  description: widget.postContent,
                  avatarPath: widget.avatarPath,
                  avatarImage: widget.avatarImage,
                ),

                SizedBox(height: 12.h),

                Text(
                  widget.postContent,
                  style: const TextStyle(
                    fontSize: 15,
                    color: Colors.black,
                  ),
                ),

                SizedBox(height: 15.h),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.thumb_up,
                          color: fbPrimary,
                          size: 17,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          '$likes',
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      '${widget.numOfComments} comments',
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),

                const Divider(height: 25),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    TextButton.icon(
                      onPressed: _toggleLike,
                      icon: Icon(
                        isLiked
                            ? Icons.thumb_up
                            : Icons.thumb_up_alt_outlined,
                        color: isLiked ? fbPrimary : fbDarkPrimary,
                      ),
                      label: Text(
                        'Like',
                        style: TextStyle(
                          color: isLiked ? fbPrimary : fbDarkPrimary,
                        ),
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: Icon(
                        Icons.comment_outlined,
                        color: fbDarkPrimary,
                      ),
                      label: Text(
                        'Comment',
                        style: TextStyle(color: fbDarkPrimary),
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: Icon(
                        Icons.share_outlined,
                        color: fbDarkPrimary,
                      ),
                      label: Text(
                        'Share',
                        style: TextStyle(color: fbDarkPrimary),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
