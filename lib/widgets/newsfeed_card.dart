import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'custom_text.dart';

class NewsFeedCard extends StatefulWidget {
  const NewsFeedCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.numOfLikes,
    required this.date,
    required this.avatarUrl,
    this.hasImage = false,
    this.imageUrl,
    this.numOfComments = 0,
    this.numOfShares = 0,
  });

  final String userName;
  final String postContent;
  final int numOfLikes;
  final String date;
  final bool hasImage;
  final String? imageUrl;
  final String? avatarUrl;
  final int numOfComments;
  final int numOfShares;

  @override
  State<NewsFeedCard> createState() => _NewsFeedCardState();
}

class _NewsFeedCardState extends State<NewsFeedCard> {
  late int _likeCount;
  bool _isLiked = false;

  @override
  void initState() {
    super.initState();
    _likeCount = widget.numOfLikes;
  }

  @override
  void didUpdateWidget(covariant NewsFeedCard oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.numOfLikes != widget.numOfLikes && !_isLiked) {
      _likeCount = widget.numOfLikes;
    }
  }

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
      _likeCount += _isLiked ? 1 : -1;
    });
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  // Detect whether the image is online or local.
  bool _isNetworkImage(String path) {
    return path.startsWith('http://') ||
        path.startsWith('https://');
  }

  // Enhancement 2: Profile picture.
  Widget _buildAvatar() {
  final path = widget.avatarUrl;

  if (path == null || path.trim().isEmpty) {
    return const CircleAvatar(
      child: Icon(Icons.person),
    );
  }

  final image = _isNetworkImage(path)
      ? Image.network(
          path,
          width: 42.w,
          height: 42.w,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            debugPrint('AVATAR LOAD ERROR: $error');
            return const CircleAvatar(
              child: Icon(Icons.person),
            );
          },
        )
      : Image.asset(
          path,
          width: 42.w,
          height: 42.w,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            debugPrint('AVATAR LOAD ERROR: $error');
            return const CircleAvatar(
              child: Icon(Icons.person),
            );
          },
        );

  return ClipOval(child: image);
}

  // Enhancement 1: Image placeholder.
  Widget _buildImagePlaceholder() {
    return Container(
      width: double.infinity,
      height: 220.h,
      color: const Color(0xFFE9E9E9),
      alignment: Alignment.center,
      child: Icon(
        Icons.image_outlined,
        size: 54.sp,
        color: Colors.grey,
      ),
    );
  }

  // Display either a local or online post picture.
  Widget _buildPostImage() {
  final path = widget.imageUrl;

  if (path == null || path.trim().isEmpty) {
    return _buildImagePlaceholder();
  }

  if (_isNetworkImage(path)) {
    return Image.network(
      path,
      width: double.infinity,
      height: 220.h,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        debugPrint('POST IMAGE ERROR: $error');
        return _buildImagePlaceholder();
      },
    );
  }

  return Image.asset(
    path,
    width: double.infinity,
    height: 220.h,
    fit: BoxFit.cover,
    errorBuilder: (context, error, stackTrace) {
      debugPrint('POST IMAGE ERROR: $error');
      return _buildImagePlaceholder();
    },
  );
}

  @override
  Widget build(BuildContext context) {
    return Card(
      color: FB_CARD_BACKGROUND,
      margin: EdgeInsets.symmetric(
        horizontal: 10.w,
        vertical: 7.h,
      ),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Profile picture, name, date, and menu.
            Row(
              children: [
                _buildAvatar(),

                SizedBox(width: 10.w),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: widget.userName,
                        fontSize: 15.sp,
                        color: FB_TEXT_COLOR,
                        fontWeight: FontWeight.bold,
                      ),

                      SizedBox(height: 2.h),

                      Row(
                        children: [
                          CustomText(
                            text: widget.date,
                            fontSize: 11.sp,
                            color: FB_MUTED_TEXT,
                          ),

                          SizedBox(width: 5.w),

                          Icon(
                            Icons.public,
                            size: 12.sp,
                            color: FB_MUTED_TEXT,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                IconButton(
                  tooltip: 'More options',
                  onPressed: () => _showMessage('More options'),
                  icon: Icon(
                    Icons.more_horiz,
                    size: 23.sp,
                  ),
                ),
              ],
            ),

            SizedBox(height: 10.h),

            // Post text.
            CustomText(
              text: widget.postContent,
              fontSize: 14.sp,
              color: FB_TEXT_COLOR,
            ),

            // Display image only when hasImage is true.
            if (widget.hasImage) ...[
              SizedBox(height: 10.h),

              ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: _buildPostImage(),
              ),
            ],

            SizedBox(height: 10.h),

            // Likes, comments, and shares.
            Row(
              children: [
                Icon(
                  Icons.thumb_up,
                  size: 16.sp,
                  color: FB_PRIMARY,
                ),

                SizedBox(width: 5.w),

                CustomText(
                  text: '$_likeCount',
                  fontSize: 12.sp,
                  color: FB_MUTED_TEXT,
                ),

                const Spacer(),

                CustomText(
                  text: '${widget.numOfComments} comments',
                  fontSize: 11.sp,
                  color: FB_MUTED_TEXT,
                ),

                SizedBox(width: 10.w),

                CustomText(
                  text: '${widget.numOfShares} shares',
                  fontSize: 11.sp,
                  color: FB_MUTED_TEXT,
                ),
              ],
            ),

            Divider(
              height: 18.h,
              color: FB_DIVIDER,
            ),

            // Like, Comment, and Share buttons.
            Row(
              children: [
                Expanded(
                  child: TextButton.icon(
                    onPressed: _toggleLike,
                    icon: Icon(
                      _isLiked
                          ? Icons.thumb_up
                          : Icons.thumb_up_alt_outlined,
                      color: _isLiked
                          ? FB_PRIMARY
                          : FB_MUTED_TEXT,
                      size: 18.sp,
                    ),
                    label: Text(
                      'Like',
                      style: TextStyle(
                        color: _isLiked
                            ? FB_PRIMARY
                            : FB_MUTED_TEXT,
                        fontSize: 12.sp,
                      ),
                    ),
                  ),
                ),

                Expanded(
                  child: TextButton.icon(
                    onPressed: () =>
                        _showMessage('Comment button tapped'),
                    icon: Icon(
                      Icons.mode_comment_outlined,
                      color: FB_MUTED_TEXT,
                      size: 18.sp,
                    ),
                    label: Text(
                      'Comment',
                      style: TextStyle(
                        color: FB_MUTED_TEXT,
                        fontSize: 12.sp,
                      ),
                    ),
                  ),
                ),

                Expanded(
                  child: TextButton.icon(
                    onPressed: () =>
                        _showMessage('Share button tapped'),
                    icon: Icon(
                      Icons.share_outlined,
                      color: FB_MUTED_TEXT,
                      size: 18.sp,
                    ),
                    label: Text(
                      'Share',
                      style: TextStyle(
                        color: FB_MUTED_TEXT,
                        fontSize: 12.sp,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 5.h),

            // Comment input field.
            Row(
              children: [
                CircleAvatar(
                  radius: 15.r,
                  backgroundColor: const Color(0xFFE5E7EB),
                  child: Icon(
                    Icons.person,
                    size: 18.sp,
                    color: FB_MUTED_TEXT,
                  ),
                ),

                SizedBox(width: 8.w),

                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF0F2F5),
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: TextField(
                      minLines: 1,
                      maxLines: 3,
                      decoration: InputDecoration(
                        hintText: 'Write a comment...',
                        hintStyle: TextStyle(
                          color: FB_MUTED_TEXT,
                          fontSize: 12.sp,
                        ),
                        border: InputBorder.none,
                        isDense: true,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 8.h),

            CustomText(
              text: 'View comments',
              fontSize: 12.sp,
              color: FB_TEXT_COLOR,
              fontWeight: FontWeight.bold,
            ),
          ],
        ),
      ),
    );
  }
}