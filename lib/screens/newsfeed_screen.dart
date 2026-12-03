import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.only(
        top: 5,
        bottom: 12,
      ),

      children: const [
        NewsFeedCard(
          userName: 'Wally Bayola',
          postContent: 'Abangan nyo ko sa Eat Bulaga!',
          numOfLikes: 100,
          numOfComments: 10,
          numOfShares: 2,
          date: 'December 1',
          hasImage: true,
          imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQKa6ETqFb6t0ZRpqm52l_vvMlKw407b8vmyaIFwKb2Zsj8bHYz6OuV_Yw&s=10',
          avatarUrl: 'assets/images/wally.jpg',
        ),

        NewsFeedCard(
          userName: 'Diwata',
          postContent: 'Ang sarap talaga ng hotdog ni Aljur!',
          numOfLikes: 200,
          numOfComments: 42,
          numOfShares: 5,
          date: 'December 2',
          hasImage: true,
          imageUrl: 'assets/images/hotdog.jpg',
          avatarUrl: 'assets/images/diwata.jpeg',
        ),

        NewsFeedCard(
          userName: 'Tony Fowler',
          postContent: 'AHH DADDY',
          numOfLikes: 130,
          numOfComments: 16,
          numOfShares: 4,
          date: 'December 3',
          hasImage: false,
          imageUrl: null,
          avatarUrl: 'https://cdn-images.dzcdn.net/images/cover/b760b866e6d21d8d9dfa6a764c647cdc/0x1900-000000-80-0-0.jpg',
        ),

        NewsFeedCard(
          userName: 'Vice Ganda',
          postContent: 'kain guys',
          numOfLikes: 150,
          numOfComments: 30,
          numOfShares: 8,
          date: 'December 4',
          hasImage: true,
          imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSjOgUhIzm18SyUOLvlueEVAorobxoKbZOv6zJ4neUv_NNE0g_g_xSN8lk&s=10',
          avatarUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSjOgUhIzm18SyUOLvlueEVAorobxoKbZOv6zJ4neUv_NNE0g_g_xSN8lk&s=10',
        ),

        NewsFeedCard(
          userName: 'Golem',
          postContent: 'with tropa kong baliw',
          numOfLikes: 75,
          numOfComments: 10,
          numOfShares: 2,
          date: 'December 5',
          hasImage: true,
          imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTw6wOqFKHLKma0jjCFnYqKZwFL8S5FzCf81ZoRdA803dygIVKkS4P2j7I&s=10',
          avatarUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQsT91GU15d-SS_orkzS0oiYanTpJeSEHozSZUy8_NJxg&s=10',
        ),

        NewsFeedCard(
          userName: 'Wally Bayola',
          postContent: 'Kalimutan niyo na yun tagal tagal na eh',
          numOfLikes: 120,
          numOfComments: 25,
          numOfShares: 4,
          date: 'December 6',
          hasImage: false,
          imageUrl: null,
          avatarUrl: 'assets/images/wally.jpg',
        ),

        NewsFeedCard(
          userName: 'Diwata',
          postContent: 'pares na kasing sarap ko',
          numOfLikes: 180,
          numOfComments: 35,
          numOfShares: 6,
          date: 'December 7',
          hasImage: true,
          imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQFntUGW3c-Zj4F_4gYSNGKUymd55jOrub28AIaR-8wUA&s=10',
          avatarUrl: 'assets/images/diwata.jpeg',
        ),

        NewsFeedCard(
          userName: 'Lebron James',
          postContent: 'you are my sunshine my little sunshine',
          numOfLikes: 95,
          numOfComments: 18,
          numOfShares: 3,
          date: 'December 8',
          hasImage: false,
          imageUrl: null,
          avatarUrl: 'https://i1.sndcdn.com/artworks-9R6zUytOmPor6P2n-8tUdCw-t1080x1080.jpg',
        ),

        NewsFeedCard(
          userName: 'Coco Martin',
          postContent: 'eh dumila',
          numOfLikes: 210,
          numOfComments: 50,
          numOfShares: 12,
          date: 'December 9',
          hasImage: true,
          imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS0LGxGliwwA7ho4qBdEBJKuR6BhCtMuwLRZwcu4zJIGA&s=10',
          avatarUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRdUahnjVKCFOskX4rtkjZak6PIb01xVst9zyOpd7AiUQ&s=10',
        ),

        NewsFeedCard(
          userName: 'Batang nag sabi ng "Lebron James"',
          postContent: 'Lebron James',
          numOfLikes: 65,
          numOfComments: 9,
          numOfShares: 1,
          date: 'December 10',
          hasImage: false,
          imageUrl: null,
          avatarUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT0hxL80q-iSYKTwCt0x2rAb-7lWCEzHHnMmXHQzux-ig&s=10',
        ),
      ],
    );
  }
}