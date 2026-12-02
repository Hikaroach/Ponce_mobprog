import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ponce_mobprog/widgets/custom_text.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.avatarImage,
    this.avatarPath,
  });

  final String name;
  final String post;
  final String description;
  final String? avatarImage;
  final String? avatarPath;

  Widget _buildAvatar() {
    if (avatarPath != null && avatarPath!.trim().isNotEmpty) {
      return Image.asset(
        avatarPath!,
        width: 45,
        height: 45,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return _fallbackAvatar();
        },
      );
    }

    if (avatarImage != null && avatarImage!.trim().isNotEmpty) {
      return Image.network(
        avatarImage!,
        width: 45,
        height: 45,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return _fallbackAvatar();
        },
      );
    }

    return _fallbackAvatar();
  }

  Widget _fallbackAvatar() {
    return Container(
      width: 45,
      height: 45,
      color: Colors.grey.shade200,
      child: const Icon(
        Icons.person,
        color: Colors.grey,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.all(ScreenUtil().setWidth(15)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipOval(child: _buildAvatar()),

          SizedBox(width: ScreenUtil().setWidth(12)),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(14),
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
                SizedBox(height: ScreenUtil().setHeight(3)),
                CustomText(
                  text: post,
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.black,
                ),
                SizedBox(height: ScreenUtil().setHeight(3)),
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(11),
                  color: Colors.grey,
                  fontStyle: FontStyle.italic,
                ),
              ],
            ),
          ),

          const Icon(
            Icons.more_horiz,
            color: Colors.grey,
          ),
        ],
      ),
    );
  }
}