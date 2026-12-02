import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:ponce_mobprog/constants.dart';
import 'package:ponce_mobprog/widgets/custom_text.dart';
import 'package:ponce_mobprog/widgets/custom_button.dart';
import 'package:ponce_mobprog/widgets/custom_info.dart';
import 'package:ponce_mobprog/widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final String profileName = 'Hikaru Yamaguchi';

  final int followers = 3000;
  final int following = 500;

  bool isFollowing = false;

  final List<String> photos = [
    'https://picsum.photos/seed/chatterphoto1/400/400',
    'https://picsum.photos/seed/chatterphoto2/400/400',
    'https://picsum.photos/seed/chatterphoto3/400/400',
    'https://picsum.photos/seed/chatterphoto4/400/400',
    'https://picsum.photos/seed/chatterphoto5/400/400',
    'https://picsum.photos/seed/chatterphoto6/400/400',
  ];

  Widget _networkImage(
    String url, {
    required double width,
    required double height,
    IconData fallbackIcon = Icons.person,
  }) {
    return Image.network(
      url,
      width: width,
      height: height,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: width,
          height: height,
          color: Colors.grey.shade200,
          alignment: Alignment.center,
          child: Icon(
            fallbackIcon,
            color: Colors.grey,
            size: 35,
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          // PROFILE HEADER
          Container(
            color: Colors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // COVER PHOTO AND PROFILE PICTURE
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    _networkImage(
                      'https://picsum.photos/seed/chattercover/900/400',
                      width: double.infinity,
                      height: 180,
                      fallbackIcon: Icons.image,
                    ),

                    Positioned(
                      bottom: -45,
                      left: 20,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: ClipOval(
                          child: _networkImage(
                            'https://picsum.photos/seed/chatterprofile/200/200',
                            width: 90,
                            height: 90,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: ScreenUtil().setHeight(55)),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: profileName,
                        fontSize: ScreenUtil().setSp(20),
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),

                      SizedBox(height: ScreenUtil().setHeight(12)),

                      // FOLLOWERS AND FOLLOWING
                      Row(
                        children: [
                          CustomText(
                            text: '${followers + (isFollowing ? 1 : 0)}',
                            fontSize: ScreenUtil().setSp(15),
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                          const SizedBox(width: 5),
                          CustomText(
                            text: 'Followers',
                            fontSize: ScreenUtil().setSp(13),
                            color: Colors.grey,
                          ),

                          const SizedBox(width: 15),

                          CustomText(
                            text: '$following',
                            fontSize: ScreenUtil().setSp(15),
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                          const SizedBox(width: 5),
                          CustomText(
                            text: 'Following',
                            fontSize: ScreenUtil().setSp(13),
                            color: Colors.grey,
                          ),
                        ],
                      ),

                      SizedBox(height: ScreenUtil().setHeight(15)),

                      // PROFILE BUTTONS
                      Row(
                        children: [
                          Expanded(
                            child: CustomButton(
                              buttonName:
                                  isFollowing ? 'Following' : 'Follow',
                              buttonType: 'elevated',
                              fontColor: Colors.white,
                              outlineColor: fbPrimary,
                              onPressed: () {
                                setState(() {
                                  isFollowing = !isFollowing;
                                });
                              },
                            ),
                          ),

                          const SizedBox(width: 10),

                          Expanded(
                            child: CustomButton(
                              buttonName: 'Message',
                              buttonType: 'outlined',
                              fontColor: fbPrimary,
                              outlineColor: fbPrimary,
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'Message button selected',
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: ScreenUtil().setHeight(15)),
                    ],
                  ),
                ),

                // PROFILE TABS
                TabBar(
                  indicatorColor: fbPrimary,
                  labelColor: fbPrimary,
                  unselectedLabelColor: Colors.grey,
                  tabs: const [
                    Tab(text: 'Posts'),
                    Tab(text: 'About'),
                    Tab(text: 'Photos'),
                  ],
                ),
              ],
            ),
          ),

          // TAB CONTENT
          Expanded(
            child: TabBarView(
              children: [
                _posts(),
                _about(),
                _photos(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // POSTS TAB
  Widget _posts() {
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        PostCard(
          userName: profileName,
          postContent: 'Welcome to my Chatter profile!',
          date: 'Today at 10:30 AM',
          numOfLikes: 1200,
          numOfComments: 12,
          avatarImage:
              'https://picsum.photos/seed/chatterprofile/200/200',
        ),

        PostCard(
          userName: profileName,
          postContent:
              'Enjoying new experiences and making memories!',
          date: 'Yesterday at 3:45 PM',
          numOfLikes: 850,
          numOfComments: 20,
          avatarImage:
              'https://picsum.photos/seed/chatterprofile/200/200',
          imageUrl:
              'https://picsum.photos/seed/chatterpost/800/500',
        ),

        PostCard(
          userName: profileName,
          postContent: 'A little photo dump from my recent adventures.',
          date: '2 days ago at 1:15 PM',
          numOfLikes: 950,
          numOfComments: 15,
          avatarImage:
              'https://picsum.photos/seed/chatterprofile/200/200',
        ),
      ],
    );
  }

  // ABOUT TAB
  Widget _about() {
    return ListView(
      padding: EdgeInsets.zero,
      children: const [
        CustomInfo(
          name: 'Works',
          post: 'Tourism Management Student',
          description: 'Interested in travel, tourism, and exploring new places.',
        ),

        CustomInfo(
          name: 'Education',
          post: 'National University - Manila',
          description: 'Currently studying Tourism Management.',
        ),

        CustomInfo(
          name: 'Hobbies',
          post: 'Music and Photography',
          description: 'Enjoys listening to music, taking pictures, and discovering new experiences.',
        ),
      ],
    );
  }

  // PHOTOS TAB
  Widget _photos() {
    return GridView.count(
      primary: false,
      padding: const EdgeInsets.all(12),
      crossAxisCount: 2,
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      children: photos.map((photo) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.network(
            photo,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                color: Colors.grey.shade200,
                alignment: Alignment.center,
                child: const Icon(
                  Icons.image,
                  size: 35,
                  color: Colors.grey,
                ),
              );
            },
          ),
        );
      }).toList(),
    );
  }
}