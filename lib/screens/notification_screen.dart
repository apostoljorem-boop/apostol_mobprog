import 'package:apostol_mobprog/widgets/custom_info.dart';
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
          NotificationWidget(
            name: 'Chris Evans',
            post: 'quiet day outdoors',
            description: 'liked your post',
            avatarAsset: 'assets/icons/steve.jpg',
          ),
          Divider(),
          NotificationWidget(
            name: 'Robert Downey Jr.',
            post: 'Great day with the team',
            description: 'commented on your post',
            avatarAsset: 'assets/icons/icontony.jpg',
          ),
          Divider(),
          NotificationWidget(
            name: 'Chris Hemsworth',
            post: 'A little adventure',
            description: 'shared your post',
            avatarAsset: 'assets/icons/thor.jpg',
          ),
          Divider(),
          NotificationWidget(
            name: 'Scarlett Johansson',
            post: 'Everyday moments',
            description: 'liked your photo',
            avatarAsset: 'assets/icons/steve.jpg',
          ),
          Divider(),
          NotificationWidget(
            name: 'Mark Ruffalo',
            post: 'Fresh air',
            description: 'mentioned you in a comment',
            avatarAsset: 'assets/icons/icontony.jpg',
          ),
          Divider(),
          NotificationWidget(
            name: 'Brie Larson',
            post: 'Behind-the-scenes',
            description: 'reacted to your post',
            avatarAsset: 'assets/icons/thor.jpg',
          ),
          Divider(),
          NotificationWidget(
            name: 'Tom Holland',
            post: 'A fun day on set',
            description: 'commented: This looks amazing!',
            avatarAsset: 'assets/icons/steve.jpg',
          ),
          Divider(),
          NotificationWidget(
            name: 'Zendaya',
            post: 'Feeling thankful',
            description: 'liked your update',
            avatarAsset: 'assets/icons/icontony.jpg',
          ),
          Divider(),
          NotificationWidget(
            name: 'Dwayne Johnson',
            post: 'Staying positive',
            description: 'shared your post',
            avatarAsset: 'assets/icons/thor.jpg',
          ),
          Divider(),
          NotificationWidget(
            name: 'Ryan Reynolds',
            post: 'Hope your week is good',
            description: 'liked your post',
            avatarAsset: 'assets/icons/steve.jpg',
          ),
          Divider(),
          NotificationWidget(
            name: 'Anne Hathaway',
            post: 'A peaceful moment',
            description: 'commented on your photo',
            avatarAsset: 'assets/icons/icontony.jpg',
          ),
          Divider(),
          NotificationWidget(
            name: 'Keanu Reeves',
            post: 'A kind and thoughtful day',
            description: 'sent you a reaction',
            avatarAsset: 'assets/icons/thor.jpg',
          ),
          Divider(),
          NotificationWidget(
            name: 'Gal Gadot',
            post: 'Weekend updates',
            description: 'liked 3 of your photos',
            avatarAsset: 'assets/icons/steve.jpg',
          ),
          Divider(),
          NotificationWidget(
            name: 'Chris Pratt',
            post: 'Travel highlights',
            description: 'started following you',
            avatarAsset: 'assets/icons/steve.jpg',
          ),
          Divider(),
          NotificationWidget(
            name: 'Emma Stone',
            post: 'Studio moments',
            description: 'replied to your comment',
            avatarAsset: 'assets/icons/icontony.jpg',
          ),
          Divider(),
          NotificationWidget(
            name: 'Pedro Pascal',
            post: 'New project',
            description: 'mentioned you in a post',
            avatarAsset: 'assets/icons/thor.jpg',
          ),
          Divider(),
          NotificationWidget(
            name: 'Florence Pugh',
            post: 'Today in the city',
            description: 'liked your latest post',
            avatarAsset: 'assets/icons/thor.jpg',
          ),
          Divider(),
          NotificationWidget(
            name: 'Oscar Isaac',
            post: 'Good people, good energy',
            description: 'shared a photo with you',
            avatarAsset: 'assets/icons/icontony.jpg',
          ),
          Divider(),
          NotificationWidget(
            name: 'Anya Taylor-Joy',
            post: 'A new adventure',
            description: 'invited you to an event',
            avatarAsset: 'assets/icons/steve.jpg',
          ),
          Divider(),
          NotificationWidget(
            name: 'Henry Cavill',
            post: 'Training update',
            description: 'reacted to your story',
            avatarAsset: 'assets/icons/thor.jpg',
          ),
        ],
      ),
    );
  }
}
