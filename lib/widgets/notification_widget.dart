import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:apostol_mobprog/constants.dart';
import 'package:material_ui/material_ui.dart';

class NotificationWidget extends StatelessWidget {
  const NotificationWidget({
    super.key,
    required this.name,
    required this.post,
    required this.description,
  });

  final String name;
  final String post;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        children: [
          const Icon(Icons.person, size: 30, color: fbBrown),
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
          Icon(
            Icons.more_horiz,
            size: ScreenUtil().setSp(24),
            color: fbBrown,
          ),
        ],
      ),
    );
  }
}
