import 'package:flutter/material.dart';

import '../../../core/app_colors.dart';
import '../../../core/app_strings.dart';
import '../../../core/app_widgets.dart';
import '../../../models/demo_content.dart';

class StoriesSection extends StatelessWidget {
  const StoriesSection({super.key, required this.onStoryTap});

  final ValueChanged<StoryData> onStoryTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.white,
      padding: const EdgeInsets.only(top: 12, bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 0, 16, 10),
            child: Text(
              AppStrings.stories,
              style: TextStyle(
                fontSize: 16,
                color: AppColors.black,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          SizedBox(
            height: 178,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              scrollDirection: Axis.horizontal,
              itemCount: DemoContent.stories.length,
              separatorBuilder: (_, _) => const SizedBox(width: 9),
              itemBuilder: (context, index) => _StoryCard(
                story: DemoContent.stories[index],
                onTap: () => onStoryTap(DemoContent.stories[index]),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StoryCard extends StatelessWidget {
  const _StoryCard({required this.story, required this.onTap});

  final StoryData story;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 108,
      child: Material(
        clipBehavior: Clip.antiAlias,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          onTap: onTap,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(story.image, fit: BoxFit.cover),
              if (story.isCurrentUser)
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    height: 54,
                    color: AppColors.white,
                    alignment: Alignment.bottomCenter,
                    padding: const EdgeInsets.only(bottom: 9),
                    child: const Text(
                      AppStrings.createStory,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                )
              else
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.transparent, Color(0xAA000000)],
                      stops: [0.55, 1],
                    ),
                  ),
                ),
              if (story.isCurrentUser)
                Positioned(
                  bottom: 34,
                  left: 38,
                  child: Container(
                    width: 31,
                    height: 31,
                    decoration: BoxDecoration(
                      color: AppColors.facebookBlue,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.white, width: 3),
                    ),
                    child: const Icon(
                      Icons.add,
                      size: 20,
                      color: AppColors.white,
                    ),
                  ),
                )
              else ...[
                Positioned(
                  top: 9,
                  left: 9,
                  child: Avatar(
                    asset: story.image,
                    size: 36,
                    borderColor: AppColors.facebookBlue,
                  ),
                ),
                Positioned(
                  left: 9,
                  right: 6,
                  bottom: 9,
                  child: Text(
                    story.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      shadows: [Shadow(color: Colors.black54, blurRadius: 3)],
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
