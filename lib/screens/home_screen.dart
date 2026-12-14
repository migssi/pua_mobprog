import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../widgets/custom_text.dart';
import 'newsfeed_screen.dart';
import 'notification_screen.dart' as notif_screen;
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final PageController _pageController = PageController();

  final List<String> _titles = [
    'Parang fb.com',
    'Notifications',
    'Miguel Pua',
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FB_FEED_BACKGROUND,

      // Dynamic AppBar title
      appBar: AppBar(
        backgroundColor: FB_CARD_BACKGROUND,
        foregroundColor: FB_TEXT_COLOR,
        shadowColor: FB_TEXT_COLOR_WHITE,
        elevation: 2,

        title: CustomText(
          text: _titles[_selectedIndex],
          fontSize: 25.sp,
          color: FB_PRIMARY,
          fontWeight: FontWeight.bold,
        ),
      ),

      // Different screen for each navigation button
      body: PageView(
        controller: _pageController,

        onPageChanged: (page) {
          setState(() {
            _selectedIndex = page;
          });
        },

        children: [
          const NewsFeedScreen(),
          const notif_screen.NotificationScreen(),
          const ProfileScreen(),
        ],
      ),

      // Bottom navigation
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: FB_CARD_BACKGROUND,
        showSelectedLabels: true,
        showUnselectedLabels: true,

        currentIndex: _selectedIndex,
        selectedItemColor: FB_PRIMARY,
        unselectedItemColor: FB_MUTED_TEXT,

        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });

          _pageController.animateToPage(
            index,
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeInOut,
          );
        },
        // Bottom navigation items
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

