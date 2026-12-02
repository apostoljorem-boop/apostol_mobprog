import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:apostol_mobprog/constants.dart';
import 'package:material_ui/material_ui.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.avatarImage,
    this.avatarAsset,
  });

  final String name;
  final String post;
  final String description;
  final String? avatarImage;
  final String? avatarAsset;

  @override
  Widget build(BuildContext context) {
    final networkAvatar = avatarImage?.trim();
    final assetAvatar = avatarAsset?.trim();
    final ImageProvider<Object>? avatarProvider =
        networkAvatar != null && networkAvatar.isNotEmpty
        ? NetworkImage(networkAvatar)
        : assetAvatar != null && assetAvatar.isNotEmpty
        ? AssetImage(assetAvatar)
        : null;

    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        children: [
          CircleAvatar(
            radius: 15,
            backgroundImage: avatarProvider,
            child: avatarProvider == null
                ? const Icon(Icons.person, size: 20, color: fbBrown)
                : null,
          ),
          SizedBox(width: ScreenUtil().setWidth(10)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    fontSize: ScreenUtil().setSp(20),
                    color: fbSecondary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  'Post: $post',
                  style: TextStyle(
                    fontSize: ScreenUtil().setSp(13),
                    color: fbBrown,
                  ),
                ),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: ScreenUtil().setSp(12),
                    color: fbBrown,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          Icon(Icons.more_horiz, size: ScreenUtil().setSp(24), color: fbBrown),
        ],
      ),
    );
  }
}

typedef NotificationWidget = CustomInfo;
