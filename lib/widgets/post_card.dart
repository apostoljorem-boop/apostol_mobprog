import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:apostol_mobprog/constants.dart';
import 'package:apostol_mobprog/widgets/custom_text.dart';
import 'package:material_ui/material_ui.dart';

class PostCard extends StatelessWidget {
  final String userName;
  final String? avatarAsset;
  final String? avatarImage;
  final String postContent;
  final String date;
  final int? numOfLikes;
  final bool? hasImage;
  final String? postImageAsset;
  const PostCard({
    super.key,
    required this.userName,
    this.avatarAsset,
    this.avatarImage,
    required this.postContent,
    required this.date,
    this.numOfLikes,
    this.hasImage,
    this.postImageAsset,
  });

  @override
  Widget build(BuildContext context) {
    final postImage = postImageAsset?.trim();
    ImageProvider<Object>? avatarProvider;
    final networkAvatar = avatarImage?.trim();
    final assetAvatar = avatarAsset?.trim();
    if (networkAvatar != null && networkAvatar.isNotEmpty) {
      avatarProvider = NetworkImage(networkAvatar);
    } else if (assetAvatar != null && assetAvatar.isNotEmpty) {
      avatarProvider = AssetImage(assetAvatar);
    }
    final screenUtilSp = ScreenUtil().setSp(10);
    final screenUtilWidth = ScreenUtil().setWidth(10);
    final screenUtilFontUserNameSize = ScreenUtil().setSp(15);
    final screenUtilIconSize = ScreenUtil().setSp(15);

    return Card(
      color: fbLightPrimary,
      margin: EdgeInsets.all(screenUtilSp),
      child: Padding(
        padding: EdgeInsets.all(screenUtilSp),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor: fbPrimary,
                  backgroundImage: avatarProvider,
                  child: avatarProvider == null
                      ? Text(
                          userName.isEmpty ? '?' : userName[0],
                          style: const TextStyle(color: fbLightPrimary),
                        )
                      : null,
                ),
                SizedBox(width: screenUtilWidth),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: userName,
                      fontSize: screenUtilFontUserNameSize,
                      color: fbSecondary,
                      fontWeight: FontWeight.bold,
                    ), // CustomText
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CustomText(
                          text: date,
                          fontSize: ScreenUtil().setSp(12),
                          color: fbBrown,
                        ), // CustomText
                        SizedBox(width: ScreenUtil().setWidth(3)),
                        Icon(
                          Icons.public,
                          color: fbBrown,
                          size: screenUtilIconSize,
                        ), // Icon
                      ],
                    ), // Row
                  ],
                ), // Column
                Spacer(),
                Icon(Icons.more_horiz),
              ],
            ), // Row
            SizedBox(height: ScreenUtil().setHeight(5)),
            // post Content
            CustomText(
              text: postContent,
              fontSize: ScreenUtil().setSp(12),
              color: fbSecondary,
            ), // CustomText
            SizedBox(height: ScreenUtil().setHeight(5)),
            if (postImage != null && postImage.isNotEmpty)
              Image(image: AssetImage(postImage))
            else if (hasImage == true)
              const Image(image: AssetImage('assets/images/tony.jpg')),

            Row(
              children: [
                CustomText(
                  text: numOfLikes.toString(),
                  fontSize: ScreenUtil().setSp(12),
                  color: fbBrown,
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton.icon(
                  onPressed: () {
                    // print('Like button pressed');
                  },
                  icon: Icon(Icons.thumb_up, color: fbPeach),
                  label: CustomText(
                    text: 'Like',
                    fontSize: ScreenUtil().setSp(12),
                    color: fbSecondary,
                  ), // CustomText
                ), // TextButton.icon
                TextButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.mode_comment_outlined, color: fbSecondary),
                  label: CustomText(
                    text: 'Comment',
                    fontSize: ScreenUtil().setSp(12),
                    color: fbSecondary,
                  ),
                ),
                TextButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.redo, color: fbSecondary),
                  label: CustomText(
                    text: 'Share',
                    fontSize: ScreenUtil().setSp(12),
                    color: fbSecondary,
                  ), // CustomText
                ), // TextButton.icon
              ],
            ), // Row
            Row(
              children: [
                CircleAvatar(
                  radius: 14,
                  backgroundImage: const AssetImage(
                    'assets/icons/profilepic.jpg',
                  ),
                ),
                SizedBox(width: ScreenUtil().setWidth(10)),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.fromLTRB(
                      ScreenUtil().setWidth(10),
                      0,
                      0,
                      0,
                    ), // EdgeInsets.fromLTRB
                    alignment: Alignment.centerLeft,
                    height: ScreenUtil().setHeight(25),
                    decoration: BoxDecoration(
                      color: fbPeach,
                      borderRadius: BorderRadius.all(
                        Radius.circular(ScreenUtil().setSp(10)),
                      ), // BorderRadius.all
                    ), // BoxDecoration
                    child: CustomText(
                      text: 'Write a comment...',
                      fontSize: ScreenUtil().setSp(11),
                      color: fbSecondary,
                    ), // CustomText
                  ), // Container
                ),
              ],
            ), // Row
            SizedBox(height: ScreenUtil().setHeight(10)),
            CustomText(
              text: 'View all comments',
              fontSize: ScreenUtil().setSp(12),
              fontWeight: FontWeight.bold,
              color: fbSecondary,
            ), // CustomText
          ],
        ), // Column
      ), // Padding
    ); // Card
  }
}

typedef NewsfeedCard = PostCard;
