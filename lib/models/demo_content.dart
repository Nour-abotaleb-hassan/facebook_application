import '../core/app_assets.dart';
import '../core/app_strings.dart';
import 'post.dart';

class DemoContent {
  DemoContent._();

  static const List<StoryData> stories = [
    StoryData(
      name: 'Your story',
      image: AppAssets.currentUser,
      isCurrentUser: true,
    ),
    StoryData(name: 'Nour Ahmed', image: AppAssets.storyOne),
    StoryData(name: 'Omar Samy', image: AppAssets.storyTwo),
    StoryData(name: 'Mariam Ali', image: AppAssets.storyThree),
    StoryData(name: 'Ali Hassan', image: AppAssets.storyFour),
    StoryData(name: 'Salma Youssef', image: AppAssets.storyFive),
  ];

  static const List<Post> posts = [
    Post(
      id: 'route',
      author: AppStrings.routeName,
      avatarAsset: AppAssets.routeBlue,
      time: '8h',
      caption: AppStrings.routeCaption,
      imageAsset: AppAssets.routePost,
      likeCount: 120,
      commentCount: 40,
    ),
    Post(
      id: 'football',
      author: AppStrings.footballName,
      avatarAsset: AppAssets.manAvatar,
      time: '2h',
      caption: AppStrings.footballCaption,
      imageAsset: AppAssets.footballPost,
      likeCount: 248,
      commentCount: 32,
    ),
    Post(
      id: 'beach',
      author: AppStrings.beachName,
      avatarAsset: AppAssets.womanAvatar,
      time: '1d',
      caption: AppStrings.beachCaption,
      imageAsset: AppAssets.beachPost,
      likeCount: 86,
      commentCount: 12,
    ),
  ];
}

class StoryData {
  const StoryData({
    required this.name,
    required this.image,
    this.isCurrentUser = false,
  });

  final String name;
  final String image;
  final bool isCurrentUser;
}
