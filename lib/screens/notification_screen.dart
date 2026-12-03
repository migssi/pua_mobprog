import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../widgets/notification.dart' as notif;

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final names = [
      'Jose Mari Chan',
      'Diwata',
      'Wally Bayola',
      'Vice Ganda',
      'Lebron James',
    ];

    final avatars = [
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRYlvMe79nVN5o-cX8rqKhnfh12ArGDISb4KpcsONb-gzNKaKng7V2hBE2M&s=10',
      'assets/images/diwata.jpeg',
      'assets/images/wally.jpg',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSjOgUhIzm18SyUOLvlueEVAorobxoKbZOv6zJ4neUv_NNE0g_g_xSN8lk&s=10',
      'https://i1.sndcdn.com/artworks-9R6zUytOmPor6P2n-8tUdCw-t1080x1080.jpg',
    ];

    final posts = [
      'liked your post.',
      'commented on your photo.',
      'shared your post.',
      'mentioned you in a post.',
      'reacted to your update.',
    ];

    final times = [
      '2 minutes ago',
      '10 minutes ago',
      '30 minutes ago',
      '1 hour ago',
    ];

    return Container(
      color: FB_FEED_BACKGROUND,
      child: ListView.separated(
        padding: EdgeInsets.symmetric(vertical: 8.h),
        itemCount: 20,

        itemBuilder: (context, index) {
          return notif.Notification(
            name: names[index % names.length],
            post: posts[index % posts.length],
            description: times[index % times.length],
            avatarUrl: avatars[index % avatars.length],
          );
        },

        separatorBuilder: (context, index) {
          return Divider(
            height: 1,
            color: FB_DIVIDER,
          );
        },
      ),
    );
  }
}