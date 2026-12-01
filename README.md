 Ponce – Mobile Programming

 Lab Activity 1: Discussion

 Enhancement 1: Image Integration in Newsfeed Card

For this enhancement, I used the `Image.asset()` widget in my `newsfeed_card.dart` to display pictures in the newsfeed. I saved the images inside the assets/images folder of my project.

I also added a `hasImage` variable to check if a post has an image or not. If the value is true, the image will be displayed using the `imagePath`. If the value is false, no image will appear in the post.

With this, I can use the same NewsfeedCard widget for posts with and without pictures. For example, Steve Rogers' post does not have an image, while Tony Stark's post has an Iron Man picture.

Enhancement 2: User Profile Avatar

For the profile picture, I used the `CircleAvatar` widget and added image assets for each user. I assigned different pictures to Steve Rogers and Tony Stark so they would have their own profile images beside their names.

 Enhancement 3: Widget-Based Like and Comment Buttons

I also created a separate widget called `PostActionButton` for the Like, Comment, and Share buttons. Instead of writing the same code for every button, I made one reusable widget where I can change the icon, label, and color depending on the button.

This made the code more organized and helped keep the buttons consistent in the newsfeed.

 Conclusion

Overall, I was able to improve my Facebook newsfeed by adding images, profile pictures, and reusable buttons. Through this activity, I learned how to use different Flutter widgets and how to make parts of my app reusable instead of repeating the same code.