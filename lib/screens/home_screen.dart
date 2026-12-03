import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/custom_text.dart';
import 'newsfeed_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FB_FEED_BACKGROUND,

      appBar: AppBar(
        backgroundColor: FB_CARD_BACKGROUND,
        foregroundColor: FB_TEXT_COLOR,
        shadowColor: FB_TEXT_COLOR_WHITE,
        elevation: 2,

        title: CustomText(
          text: 'facebook',
          fontSize: 25.sp,
          color: FB_PRIMARY,
          fontWeight: FontWeight.bold,
        ),
      ),

      body: PageView(
        controller: _pageController,

        onPageChanged: (page) {
          setState(() {
            _selectedIndex = page;
          });
        },

        children: const [
          NewsFeedScreen(),

          Center(
            child: Text(
              'No notifications yet',
              style: TextStyle(
                color: FB_MUTED_TEXT,
              ),
            ),
          ),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: FB_CARD_BACKGROUND,
        showSelectedLabels: false,
        showUnselectedLabels: false,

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

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
        ],
      ),
    );
  }
}