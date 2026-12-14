
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_button.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int _selectedTab = 0;

  final String profileName = 'Miguel';
  final String followers = '1.8K';
  final String following = '10';

  // Profile picture
  final String profilePicture =
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTKi46We656aGBoEezJ756oRxQzh4stCpU_M3E01-NhGBgIkgm-CLKoNVY&s=10';

  // Cover photo
  final String coverPhoto =
      'https://static.wikia.nocookie.net/ultradragonball/images/3/32/Inf1.png/revision/latest?cb=20220321233436';

  // Photos gallery
  final List<String> photos = [
    'https://static.wikia.nocookie.net/ultradragonball/images/3/32/Inf1.png/revision/latest?cb=20220321233436',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTKi46We656aGBoEezJ756oRxQzh4stCpU_M3E01-NhGBgIkgm-CLKoNVY&s=10',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTpBaSWexQVAKqntcg431wJEjS-Khv-gUOYWnA1YZZLOeWFCVN9_hoTQho&s=10',
    'assets/images/diwata.jpeg',
  ];

  // Load local or online images
  Widget buildProfileImage(
    String imagePath, {
    BoxFit fit = BoxFit.cover,
  }) {
    final isNetworkImage =
        imagePath.startsWith('http://') ||
        imagePath.startsWith('https://');

    return isNetworkImage
        ? Image.network(
            imagePath,
            fit: fit,
            width: double.infinity,
            height: double.infinity,
            errorBuilder: (context, error, stackTrace) {
              return _imageError();
            },
          )
        : Image.asset(
            imagePath,
            fit: fit,
            width: double.infinity,
            height: double.infinity,
            errorBuilder: (context, error, stackTrace) {
              return _imageError();
            },
          );
  }

  // Image error placeholder
  Widget _imageError() {
    return Container(
      color: Colors.grey.shade300,
      alignment: Alignment.center,
      child: const Icon(
        Icons.image_not_supported,
        color: Colors.grey,
      ),
    );
  }

  // Cover photo and profile picture
  Widget _buildProfileHeader() {
    return Column(
      children: [
        Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.bottomCenter,
          children: [
            SizedBox(
              height: 190.h,
              width: double.infinity,
              child: buildProfileImage(coverPhoto),
            ),

            Positioned(
              bottom: -50.h,
              child: Container(
                padding: EdgeInsets.all(4.r),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: ClipOval(
                  child: SizedBox(
                    width: 105.r,
                    height: 105.r,
                    child: buildProfileImage(profilePicture),
                  ),
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: 60.h),

        Text(
          profileName,
          style: TextStyle(
            fontSize: 22.sp,
            fontWeight: FontWeight.bold,
          ),
        ),

        SizedBox(height: 8.h),

        Text(
          '$followers Followers · $following Following',
          style: TextStyle(
            fontSize: 13.sp,
            color: Colors.grey,
          ),
        ),

        SizedBox(height: 15.h),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomButton(
              buttonName: 'Follow',
              fontColor: Colors.white,
              outlineColor: Colors.blue,
              onPressed: () {},
            ),

            SizedBox(width: 10.w),

            CustomButton(
              buttonType: 'outlined',
              buttonName: 'Message',
              fontColor: Colors.blue,
              outlineColor: Colors.blue,
              onPressed: () {},
            ),
          ],
        ),

        SizedBox(height: 15.h),
      ],
    );
  }

  // Profile tabs
  Widget _buildTab(String title, int index) {
    final isSelected = _selectedTab == index;

    return Expanded(
      child: InkWell(
        onTap: () {
          setState(() {
            _selectedTab = index;
          });
        },
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 12.h),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: isSelected
                    ? Colors.blue
                    : Colors.transparent,
                width: 3,
              ),
            ),
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13.sp,
              fontWeight: FontWeight.bold,
              color: isSelected
                  ? Colors.blue
                  : Colors.grey,
            ),
          ),
        ),
      ),
    );
  }

  // Posts tab
  Widget _buildPosts() {
    return Column(
      children: [
        PostCard(
          userName: profileName,
          postContent: 'Welcome to my profile!',
          numOfLikes: 25,
          date: 'Today',
          avatarUrl: profilePicture,
          hasImage: false,
          numOfComments: 5,
          numOfShares: 2,
        ),

        PostCard(
          userName: profileName,
          postContent: 'Super Saiyan Goku',
          numOfLikes: 100,
          date: 'December 15, 2026',
          avatarUrl: profilePicture,
          hasImage: true,
          imageUrl: "https://static.wikia.nocookie.net/dbmoves/images/c/c4/1924171.jpg/revision/latest?cb=20111027070412",
          numOfComments: 5,
          numOfShares: 2,
        ),
      ],
    );
  }

  // About tab
  Widget _buildAbout() {
    return Card(
      margin: EdgeInsets.all(12.w),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'About Me',
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 15.h),

            const ListTile(
              leading: Icon(Icons.school),
              title: Text('Education'),
              subtitle: Text('National University'),
            ),

            const ListTile(
              leading: Icon(Icons.location_on),
              title: Text('Location'),
              subtitle: Text('Philippines'),
            ),

            const ListTile(
              leading: Icon(Icons.favorite),
              title: Text('Interests'),
              subtitle: Text('Technology, Music, and Gaming'),
            ),
          ],
        ),
      ),
    );
  }

  // Photos tab
  Widget _buildPhotos() {
    return Padding(
      padding: EdgeInsets.all(8.w),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: photos.length,
        gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 5,
          mainAxisSpacing: 5,
        ),
        itemBuilder: (context, index) {
          return buildProfileImage(photos[index]);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        // Profile header
        _buildProfileHeader(),

        // Profile tabs
        Row(
          children: [
            _buildTab('Posts', 0),
            _buildTab('About', 1),
            _buildTab('Photos', 2),
          ],
        ),

        // Selected tab content
        if (_selectedTab == 0) _buildPosts(),
        if (_selectedTab == 1) _buildAbout(),
        if (_selectedTab == 2) _buildPhotos(),
      ],
    );
  }
}
