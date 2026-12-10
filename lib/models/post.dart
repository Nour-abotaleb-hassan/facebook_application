class Post {
  const Post({
    required this.id,
    required this.author,
    required this.avatarAsset,
    required this.time,
    required this.caption,
    this.imageAsset,
    required this.likeCount,
    required this.commentCount,
  });

  final String id;
  final String author;
  final String avatarAsset;
  final String time;
  final String caption;
  final String? imageAsset;
  final int likeCount;
  final int commentCount;
}
