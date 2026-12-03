import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_text.dart';

class Notification extends StatelessWidget {
  const Notification({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.avatarUrl,
  });

  final String name;
  final String post;
  final String description;
  final String? avatarUrl;

  // Display local or online profile pictures.
  Widget _buildAvatar() {
    final path = avatarUrl;

    if (path == null || path.trim().isEmpty) {
      return CircleAvatar(
        radius: 25.r,
        child: const Icon(Icons.person),
      );
    }

    final isOnline = path.startsWith('http://') ||
        path.startsWith('https://');

    final image = isOnline
        ? Image.network(
            path,
            width: 50.w,
            height: 50.w,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return const CircleAvatar(
                child: Icon(Icons.person),
              );
            },
          )
        : Image.asset(
            path,
            width: 50.w,
            height: 50.w,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return const CircleAvatar(
                child: Icon(Icons.person),
              );
            },
          );

    return ClipOval(child: image);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.all(15.w),
      child: Row(
        children: [
          _buildAvatar(),

          SizedBox(width: 10.w),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: 17.sp,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),

                CustomText(
                  text: post,
                  fontSize: 13.sp,
                  color: Colors.black,
                ),

                CustomText(
                  text: description,
                  fontSize: 12.sp,
                  color: Colors.grey,
                  fontStyle: FontStyle.italic,
                ),
              ],
            ),
          ),

          Icon(
            Icons.more_horiz,
            color: Colors.grey,
            size: 22.sp,
          ),
        ],
      ),
    );
  }
}