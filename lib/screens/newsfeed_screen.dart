import 'package:apostol_mobprog/widgets/newsfeed_card.dart';
import 'package:material_ui/material_ui.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        NewsfeedCard(
          userName: 'Chris Evans',
          avatarAsset: 'assets/icons/steve.jpg',
          postContent: 'quiet day outdoors is always a good reset.',
          date: '2 hours ago',
          numOfLikes: 1200,
        ), // NewsfeedCard
        NewsfeedCard(
          userName: 'Robert Downey Jr.',
          avatarAsset: 'assets/icons/icontony.jpg',
          postContent: 'Grateful for a great day with the team.',
          date: 'December 1, 2023',
          numOfLikes: 3000,
          hasImage: true,
        ), // NewsfeedCard
        NewsfeedCard(
          userName: 'Chris Hemsworth',
          avatarAsset: 'assets/icons/thor.jpg',
          postContent: 'Making time for a little adventure.',
          date: 'Yesterday',
          numOfLikes: 2500,
          hasImage: true,
        ),
        NewsfeedCard(
          userName: 'Scarlett Johansson',
          avatarAsset: 'assets/icons/steve.jpg',
          postContent: 'Appreciating the small, everyday moments.',
          date: 'Yesterday',
          numOfLikes: 1800,
        ),
        NewsfeedCard(
          userName: 'Mark Ruffalo',
          avatarAsset: 'assets/icons/icontony.jpg',
          postContent: 'Spent some time outside and enjoyed the fresh air.',
          date: '2 days ago',
          numOfLikes: 950,
          hasImage: true,
        ),
        NewsfeedCard(
          userName: 'Brie Larson',
          avatarAsset: 'assets/icons/thor.jpg',
          postContent: 'Sharing a little behind-the-scenes happiness.',
          date: '2 days ago',
          numOfLikes: 2100,
        ),
        NewsfeedCard(
          userName: 'Tom Holland',
          avatarAsset: 'assets/icons/steve.jpg',
          postContent: 'A fun day on set with an amazing crew.',
          date: '3 days ago',
          numOfLikes: 3200,
          hasImage: true,
        ),
        NewsfeedCard(
          userName: 'Zendaya',
          avatarAsset: 'assets/icons/icontony.jpg',
          postContent: 'Feeling thankful for all the support.',
          date: '3 days ago',
          numOfLikes: 4100,
        ),
        NewsfeedCard(
          userName: 'Dwayne Johnson',
          avatarAsset: 'assets/icons/thor.jpg',
          postContent: 'Putting in the work and staying positive.',
          date: '4 days ago',
          numOfLikes: 5200,
          hasImage: true,
        ),
        NewsfeedCard(
          userName: 'Ryan Reynolds',
          avatarAsset: 'assets/icons/steve.jpg',
          postContent: 'Hope your week is off to a good start.',
          date: '5 days ago',
          numOfLikes: 2900,
        ),
        NewsfeedCard(
          userName: 'Anne Hathaway',
          avatarAsset: 'assets/icons/icontony.jpg',
          postContent: 'Enjoying a peaceful moment between projects.',
          date: '6 days ago',
          numOfLikes: 2400,
        ),
        NewsfeedCard(
          userName: 'Keanu Reeves',
          avatarAsset: 'assets/icons/thor.jpg',
          postContent: 'Wishing everyone a kind and thoughtful day.',
          date: '1 week ago',
          numOfLikes: 3600,
          hasImage: true,
        ),
      ],
    ); // ListView
  }
}
