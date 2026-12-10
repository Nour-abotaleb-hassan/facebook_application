import 'package:flutter/material.dart';

import '../../core/app_assets.dart';
import '../../core/app_colors.dart';
import '../../core/app_strings.dart';
import '../../models/demo_content.dart';
import '../../models/post.dart';
import 'widgets/create_post_card.dart';
import 'widgets/home_toolbar.dart';
import 'widgets/post_card.dart';
import 'widgets/post_composer_dialog.dart';
import 'widgets/section_placeholder.dart';
import 'widgets/stories_section.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final List<Post> _posts = [...DemoContent.posts];
  final Set<String> _likedPosts = {};
  final Set<String> _bookmarkedPosts = {};

  Future<void> _createPost() async {
    final caption = await showDialog<String>(
      context: context,
      builder: (_) => const PostComposerDialog(),
    );
    if (caption == null || !mounted) return;
    setState(() {
      _posts.insert(
        0,
        Post(
          id: DateTime.now().microsecondsSinceEpoch.toString(),
          author: AppStrings.currentUserName,
          avatarAsset: AppAssets.currentUser,
          time: AppStrings.now,
          caption: caption,
          likeCount: 0,
          commentCount: 0,
        ),
      );
      _selectedIndex = 0;
    });
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text(AppStrings.postCreated)));
  }

  Future<void> _search() async {
    final query = await showDialog<String>(
      context: context,
      builder: (context) => const _SearchDialog(),
    );
    if (query == null || !mounted) return;
    final hasResult = _posts.any(
      (post) =>
          post.author.toLowerCase().contains(query.toLowerCase()) ||
          post.caption.toLowerCase().contains(query.toLowerCase()),
    );
    if (!hasResult) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text(AppStrings.searchNoResults)));
    } else {
      setState(() => _selectedIndex = 0);
    }
  }

  void _openStory(StoryData story) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          story.isCurrentUser
              ? AppStrings.createStory
              : '${story.name} · ${AppStrings.storyOpened}',
        ),
      ),
    );
  }

  void _showCommentNotice() {
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text(AppStrings.commentReady)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            HomeToolbar(onCreatePost: _createPost, onSearch: _search),
            HomeTabBar(
              selectedIndex: _selectedIndex,
              onSelected: (index) => setState(() => _selectedIndex = index),
            ),
            Expanded(
              child: _selectedIndex == 0
                  ? _HomeFeed(
                      posts: _posts,
                      likedPosts: _likedPosts,
                      bookmarkedPosts: _bookmarkedPosts,
                      onCreatePost: _createPost,
                      onStoryTap: _openStory,
                      onLike: (id) => setState(() {
                        if (!_likedPosts.add(id)) _likedPosts.remove(id);
                      }),
                      onBookmark: (id) => setState(() {
                        if (!_bookmarkedPosts.add(id)) {
                          _bookmarkedPosts.remove(id);
                        }
                      }),
                      onComment: _showCommentNotice,
                      onShare: () => ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text(AppStrings.shared)),
                      ),
                    )
                  : SectionPlaceholder(index: _selectedIndex),
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeFeed extends StatelessWidget {
  const _HomeFeed({
    required this.posts,
    required this.likedPosts,
    required this.bookmarkedPosts,
    required this.onCreatePost,
    required this.onStoryTap,
    required this.onLike,
    required this.onBookmark,
    required this.onComment,
    required this.onShare,
  });

  final List<Post> posts;
  final Set<String> likedPosts;
  final Set<String> bookmarkedPosts;
  final VoidCallback onCreatePost;
  final ValueChanged<StoryData> onStoryTap;
  final ValueChanged<String> onLike;
  final ValueChanged<String> onBookmark;
  final VoidCallback onComment;
  final VoidCallback onShare;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.only(top: 8, bottom: 20),
      itemCount: posts.length + 2,
      separatorBuilder: (_, _) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        if (index == 0) return StoriesSection(onStoryTap: onStoryTap);
        if (index == 1) return CreatePostCard(onTap: onCreatePost);
        final post = posts[index - 2];
        return PostCard(
          post: post,
          liked: likedPosts.contains(post.id),
          bookmarked: bookmarkedPosts.contains(post.id),
          onLike: () => onLike(post.id),
          onBookmark: () => onBookmark(post.id),
          onComment: onComment,
          onShare: onShare,
        );
      },
    );
  }
}

class _SearchDialog extends StatefulWidget {
  const _SearchDialog();

  @override
  State<_SearchDialog> createState() => _SearchDialogState();
}

class _SearchDialogState extends State<_SearchDialog> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text(AppStrings.search),
      content: TextField(
        controller: _controller,
        autofocus: true,
        textInputAction: TextInputAction.search,
        onSubmitted: (value) => Navigator.pop(context, value.trim()),
        decoration: const InputDecoration(hintText: AppStrings.search),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text(AppStrings.cancel),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, _controller.text.trim()),
          child: const Text(AppStrings.search),
        ),
      ],
    );
  }
}
