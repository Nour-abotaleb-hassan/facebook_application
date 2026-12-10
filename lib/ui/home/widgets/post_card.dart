import 'package:flutter/material.dart';

import '../../../core/app_colors.dart';
import '../../../core/app_strings.dart';
import '../../../core/app_widgets.dart';
import '../../../models/post.dart';

class PostCard extends StatelessWidget {
  const PostCard({
    super.key,
    required this.post,
    required this.liked,
    required this.bookmarked,
    required this.onLike,
    required this.onBookmark,
    required this.onComment,
    required this.onShare,
  });

  final Post post;
  final bool liked;
  final bool bookmarked;
  final VoidCallback onLike;
  final VoidCallback onBookmark;
  final VoidCallback onComment;
  final VoidCallback onShare;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 14, 8, 10),
            child: Row(
              children: [
                Avatar(asset: post.avatarAsset, size: 42),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        post.author,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Row(
                        children: [
                          Text(
                            post.time,
                            style: const TextStyle(
                              color: AppColors.gray,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(
                            Icons.public,
                            size: 13,
                            color: AppColors.gray,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: AppStrings.moreOptions,
                  onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text(AppStrings.comingSoon)),
                  ),
                  icon: const Icon(
                    Icons.more_horiz,
                    color: AppColors.black,
                    size: 24,
                  ),
                ),
              ],
            ),
          ),
          if (post.caption.isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 10),
              child: Text(
                post.caption,
                style: const TextStyle(
                  color: AppColors.black,
                  fontSize: 14,
                  height: 1.4,
                ),
              ),
            ),
          if (post.imageAsset != null)
            AspectRatio(
              aspectRatio: 1,
              child: Image.asset(post.imageAsset!, fit: BoxFit.cover),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 10, 14, 9),
            child: Row(
              children: [
                _ReactionStack(liked: liked),
                const SizedBox(width: 7),
                Text(
                  '${post.likeCount + (liked ? 1 : 0)} ${AppStrings.likes}',
                  style: const TextStyle(color: AppColors.gray, fontSize: 12),
                ),
                const Spacer(),
                Text(
                  '${post.commentCount} ${AppStrings.comments}',
                  style: const TextStyle(color: AppColors.gray, fontSize: 12),
                ),
              ],
            ),
          ),
          const Divider(
            height: 1,
            color: AppColors.divider,
            indent: 12,
            endIndent: 12,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            child: Row(
              children: [
                Expanded(
                  child: _PostAction(
                    icon: liked ? Icons.thumb_up : Icons.thumb_up_alt_outlined,
                    label: AppStrings.like,
                    color: liked ? AppColors.facebookBlue : AppColors.gray,
                    onTap: onLike,
                  ),
                ),
                Expanded(
                  child: _PostAction(
                    icon: Icons.mode_comment_outlined,
                    label: AppStrings.comment,
                    onTap: onComment,
                  ),
                ),
                Expanded(
                  child: _PostAction(
                    icon: Icons.share_outlined,
                    label: AppStrings.share,
                    onTap: onShare,
                  ),
                ),
                IconButton(
                  tooltip: bookmarked
                      ? AppStrings.removeBookmark
                      : AppStrings.bookmark,
                  onPressed: onBookmark,
                  icon: Icon(
                    bookmarked ? Icons.bookmark : Icons.bookmark_border,
                    color: bookmarked ? AppColors.facebookBlue : AppColors.gray,
                    size: 21,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PostAction extends StatelessWidget {
  const _PostAction({
    required this.icon,
    required this.label,
    required this.onTap,
    this.color = AppColors.gray,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onTap,
      style: TextButton.styleFrom(
        foregroundColor: color,
        padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 9),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        textStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
      ),
      icon: Icon(icon, size: 19),
      label: Text(label),
    );
  }
}

class _ReactionStack extends StatelessWidget {
  const _ReactionStack({required this.liked});

  final bool liked;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 39,
      height: 20,
      child: Stack(
        children: [
          _ReactionCircle(
            color: AppColors.facebookBlue,
            icon: Icons.thumb_up,
            left: 0,
          ),
          _ReactionCircle(color: AppColors.red, icon: Icons.favorite, left: 13),
          if (!liked)
            const Positioned(
              left: 27,
              top: 1,
              child: Text('😮', style: TextStyle(fontSize: 14)),
            ),
        ],
      ),
    );
  }
}

class _ReactionCircle extends StatelessWidget {
  const _ReactionCircle({
    required this.color,
    required this.icon,
    required this.left,
  });

  final Color color;
  final IconData icon;
  final double left;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: left,
      top: 0,
      child: Container(
        width: 19,
        height: 19,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.white, width: 1.2),
        ),
        child: Icon(icon, color: AppColors.white, size: 11),
      ),
    );
  }
}
