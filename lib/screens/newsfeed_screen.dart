import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/newsfeed_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.only(
        top: 5.h,
        bottom: 12.h,
      ),
      children: const [

        NewsFeedCard(
          userName: 'Wally Bayola',
          avatarUrl: 'assets/images/wally.jpg',
          postContent: 'abangan nyo ko sa eat bulaga sa sabado',
          numOfLikes: 100,
          numOfComments: 42,
          numOfShares: 5,
          date: 'October 11',
          hasImage: false,
          imageUrl: '',
        ),

        NewsFeedCard(
          userName: 'Diwata',
          avatarUrl: 'assets/images/diwata.jpeg',
          postContent: 'ang sarap talaga ng hotdog ni aljur',
          imageUrl: 'assets/images/hotdog.jpg',
          numOfLikes: 200,
          numOfComments: 42,
          numOfShares: 5,
          date: 'December 2',
          hasImage: true,
        ),
      ],
    );
  }
}