import 'package:apostol_mobprog/widgets/notification_widget.dart';
import 'package:apostol_mobprog/constants.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: fbLightPrimary,
      width: ScreenUtil().screenWidth,
      child: ListView(
        children: const [
          NotificationWidget(name: 'Chris Evans', post: 'quiet day outdoors', description: 'liked your post'),
          Divider(),
          NotificationWidget(name: 'Robert Downey Jr.', post: 'Great day with the team', description: 'commented on your post'),
          Divider(),
          NotificationWidget(name: 'Chris Hemsworth', post: 'A little adventure', description: 'shared your post'),
          Divider(),
          NotificationWidget(name: 'Scarlett Johansson', post: 'Everyday moments', description: 'liked your photo'),
          Divider(),
          NotificationWidget(name: 'Mark Ruffalo', post: 'Fresh air', description: 'mentioned you in a comment'),
          Divider(),
          NotificationWidget(name: 'Brie Larson', post: 'Behind-the-scenes', description: 'reacted to your post'),
          Divider(),
          NotificationWidget(name: 'Tom Holland', post: 'A fun day on set', description: 'commented: This looks amazing!'),
          Divider(),
          NotificationWidget(name: 'Zendaya', post: 'Feeling thankful', description: 'liked your update'),
          Divider(),
          NotificationWidget(name: 'Dwayne Johnson', post: 'Staying positive', description: 'shared your post'),
          Divider(),
          NotificationWidget(name: 'Ryan Reynolds', post: 'Hope your week is good', description: 'liked your post'),
          Divider(),
          NotificationWidget(name: 'Anne Hathaway', post: 'A peaceful moment', description: 'commented on your photo'),
          Divider(),
          NotificationWidget(name: 'Keanu Reeves', post: 'A kind and thoughtful day', description: 'sent you a reaction'),
          Divider(),
          NotificationWidget(name: 'Gal Gadot', post: 'Weekend updates', description: 'liked 3 of your photos'),
          Divider(),
          NotificationWidget(name: 'Chris Pratt', post: 'Travel highlights', description: 'started following you'),
          Divider(),
          NotificationWidget(name: 'Emma Stone', post: 'Studio moments', description: 'replied to your comment'),
          Divider(),
          NotificationWidget(name: 'Pedro Pascal', post: 'New project', description: 'mentioned you in a post'),
          Divider(),
          NotificationWidget(name: 'Florence Pugh', post: 'Today in the city', description: 'liked your latest post'),
          Divider(),
          NotificationWidget(name: 'Oscar Isaac', post: 'Good people, good energy', description: 'shared a photo with you'),
          Divider(),
          NotificationWidget(name: 'Anya Taylor-Joy', post: 'A new adventure', description: 'invited you to an event'),
          Divider(),
          NotificationWidget(name: 'Henry Cavill', post: 'Training update', description: 'reacted to your story'),
        ],
      ),
    );
  }
}
