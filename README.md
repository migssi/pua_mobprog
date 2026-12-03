# pua_mobprogAY2627

A new Flutter project.

I managed the 10 posts by using individual NewsFeedCard widgets inside a ListView. Each post has it's own image, profile picture, etc.

For the 20 notifications, i used ListView.seperated and created a reusable notification widget.

I also added dynamic AppBar title, a Profile screen and three bottom navigation buttons for Home, Notification, and Profile.

One challenge i encounted was displaying images and profile pictures. I fixed this by adding imageURL and avatarURL parameter to the notification widget, supporting both locan and online images.