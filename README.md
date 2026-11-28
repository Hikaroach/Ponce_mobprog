Ponce – Mobile Programming

Lab Activity 1: Discussion

Enhancement 1: Image Integration in Newsfeed Card

I integrated the Flutter Image widget into the newsfeed_card.dart file to display images in the newsfeed posts. I used the Image.asset() constructor to load images from the project's assets folder.

To make the image dynamic, I used a Boolean variable called hasImage to determine whether a post contains an image or not. When hasImage is true, the Image widget displays the assigned image using the imagePath variable. When it is false, the image section is not displayed.

This allows the same NewsfeedCard widget to be reused for posts with or without images without creating separate layouts for each post.

Enhancement 2: User Profile Avatar

I used the CircleAvatar widget to display a profile image beside the user's name and post information. I used an asset image for the avatar and provided a default person icon if the image cannot be loaded.

Enhancement 3: Widget-Based Like and Comment Buttons

I created a reusable PostActionButton widget for the Like, Comment, and Share buttons. This widget accepts an icon, label, and color as parameters. This makes the buttons easier to reuse and maintain while keeping a consistent appearance throughout the newsfeed.

Conclusion

Through these enhancements, I improved the Facebook replication application by making the newsfeed more dynamic and reusable. I also learned how to use Flutter widgets to display images, customize profile avatars, and organize interface elements into reusable components.