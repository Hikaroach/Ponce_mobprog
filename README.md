 Chatter – Laboratory Activity 2A

 Laboratory Discussion

 1. How I managed to create the posts and notifications efficiently

I managed the posts by creating a reusable `NewsfeedCard` widget. Instead of writing the same layout for every post, I pass different values to the widget, such as the user's name, post content, date, number of likes, and whether the post has an image. This makes it easier to add or change posts because I only need to provide the information for each post.

For the images, I used the existing image assets for the users and posts. When a post does not have an image, the app can show a placeholder instead. This keeps the post layout organized even when an image is not available.

I also used a reusable `NotificationWidget` for notifications. It receives values such as the person's name, post title, and notification description. By reusing the same widget, I can display different notifications without repeating the entire layout code.

 2. How I accomplished the enhancements

I completed the enhancements by updating the existing Flutter files:

1. Dynamic Posts – I provided each post with its own information, including its date and number of likes. I also handled posts with and without images so that the layout can display an image or a placeholder.
2. Dynamic AppBar Title** – I used the selected bottom navigation index to determine the title shown in the AppBar. The title changes when the user moves to another screen.
3. More Bottom Navigation Items** – I added more navigation items, including Home, Friends, Notifications, Profile, and Menu. Each item is connected to its corresponding page.
4. Custom App Name** – I changed the application name displayed in the app from Facebook to **Chatter**.
5. Custom Color Palette – I updated the color values in `constants.dart` and applied a lavender and purple color palette to give the application its own appearance.

 3. Challenges encountered and how I addressed them

One challenge was making the posts reusable while showing different information for each one. I addressed this by using parameters in the `NewsfeedCard` widget, so each post can have its own name, content, date, likes, and image settings.

Another challenge was handling posts that do not have an image. I addressed this by checking whether an image is available before displaying it and providing a placeholder for posts without one.

I also had to make sure that the bottom navigation items matched the pages inside the `PageView`. If the number of navigation items and pages do not match, selecting an item can lead to an incorrect page or an error. I addressed this by adding the corresponding pages and updating the selected index when the user changes screens.

Lastly, I needed to make the AppBar title and color palette consistent throughout the application. I used the selected navigation index for the title and centralized the colors in `constants.dart`, making the design easier to maintain.

 Conclusion

Through this activity, I learned how reusable Flutter widgets and parameters can make an application easier to organize and update. I also learned how to connect bottom navigation to different screens, change the AppBar title dynamically, and customize an application's name and colors. The activity helped me understand how to improve an existing interface while keeping the code structured and reusable.