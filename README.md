## Lab Activity 3A: Discussion

For this activity, I integrated the widgets I created into different screens of my Chatter application. I reused the `PostCard` widget in the Newsfeed and Profile screens so I could display posts without having to create the same layout again. I also used the `CustomInfo` widget for the Notifications screen and the About tab. For the Follow and Message buttons, I created a separate `CustomButton` widget.

One of the challenges I encountered was renaming the files and updating their imports. At first, I got errors because some of the screens were still using the old widget names. I fixed this by checking the file names and updating the imports in the necessary Dart files.

Another challenge was displaying images. Since I used both asset images and network images, I had to make sure that the application would still work if an image was missing or unavailable. I addressed this by adding fallback icons and placeholders.

I also had some errors with the color constants and Flutter package imports while working on the project. I fixed them by checking my constants file and installing the required package.

For the Photos tab, I used `GridView.count()` to arrange the images into two columns. This made the photos more organized and easier to view.

Overall, this activity helped me understand how to reuse widgets in different screens instead of writing the same code repeatedly. I also learned more about organizing Flutter files, handling images, and using GridView.