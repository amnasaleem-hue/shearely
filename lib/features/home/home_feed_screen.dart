import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../messages/messages_screen.dart';
import '../notifications/notifications_screen.dart';
import '../posts/post_detail_screen.dart';
import '../profile/other_user_profile_screen.dart';

class HomeFeedScreen extends StatelessWidget {
  const HomeFeedScreen({super.key});

  static const _folder = 'assets/home_feed_mobile';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        titleSpacing: 16,
        title: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.violet, AppColors.coral],
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              alignment: Alignment.center,
              child: const Text(
                'S',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: 18,
                ),
              ),
            ),
            const SizedBox(width: 8),
            const Text(
              'Sharely',
              style: TextStyle(
                color: AppColors.onBackground,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const NotificationsScreen()),
            ),
            icon: const Badge(
              label: Text('5'),
              child: Icon(Icons.favorite_border),
            ),
          ),
          IconButton(
            onPressed: () => Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (_) => const MessagesScreen())),
            icon: const Badge(
              label: Text('3'),
              child: Icon(Icons.chat_bubble_outline),
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: AppColors.outlineVariant),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
        children: [
          _StoriesRow(),
          const SizedBox(height: 16),
          _PostCard(
            userAsset: '$_folder/image_6.png',
            postAsset: '$_folder/image_7.png',
            username: 'noah.frames',
            time: '2h',
            location: 'Arashiyama, Kyoto',
            likes: '1,428',
            comments: '64',
            caption: 'Caught the lanterns flickering on right after a warm evening shower in Kyoto. Nothing beats wet cobblestones at dusk.',
            liked: true,
            onUserTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const OtherUserProfileScreen(),
                ),
              );
            },
            onPostTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const PostDetailScreen()),
              );
            },
          ),
          const SizedBox(height: 16),
          _SuggestedCard(),
          const SizedBox(height: 16),
          _PostCard(
            userAsset: '$_folder/image_3.png',
            postAsset: '$_folder/image_8.png',
            username: 'elena.studio',
            time: '5h',
            location: 'Copenhagen, Denmark',
            likes: '892',
            comments: '31',
            caption: "Slow Sunday mornings with oat flat whites and rough thumbnails for next week's ceramic series.",
            saved: true,
            onPostTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const PostDetailScreen()),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _StoriesRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final stories = [
      ('assets/home_feed_mobile/image_1.png', 'Your story', false),
      ('assets/home_feed_mobile/image_2.png', 'lucas.chen', true),
      ('assets/home_feed_mobile/image_3.png', 'elena.studio', true),
      ('assets/home_feed_mobile/image_4.png', 'marcus_v', true),
      ('assets/home_feed_mobile/image_5.png', 'sora.k', true),
    ];

    return Container(
      height: 112,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: stories.length,
        separatorBuilder: (_, _) => const SizedBox(width: 14),
        itemBuilder: (_, index) {
          final story = stories[index];
          return Column(
            children: [
              Container(
                width: 64,
                height: 64,
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: story.$3
                      ? const LinearGradient(
                          colors: [AppColors.violet, AppColors.coral],
                        )
                      : null,
                  border: story.$3
                      ? null
                      : Border.all(color: AppColors.outlineVariant),
                ),
                child: ClipOval(
                  child: Image.asset(story.$1, fit: BoxFit.cover),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                story.$2,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.onBackground,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _PostCard extends StatelessWidget {
  const _PostCard({
    required this.userAsset,
    required this.postAsset,
    required this.username,
    required this.time,
    required this.location,
    required this.likes,
    required this.comments,
    required this.caption,
    this.liked = false,
    this.saved = false,
    this.onUserTap,
    this.onPostTap,
  });

  final String userAsset;
  final String postAsset;
  final String username;
  final String time;
  final String location;
  final String likes;
  final String comments;
  final String caption;
  final bool liked;
  final bool saved;
  final VoidCallback? onUserTap;
  final VoidCallback? onPostTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                InkWell(
                  onTap: onUserTap,
                  child: Row(
                    children: [
                      Container(
                        width: 38,
                        height: 38,
                        padding: const EdgeInsets.all(2),
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            colors: [
                              Color.fromARGB(255, 95, 19, 226),
                              AppColors.coral,
                            ],
                          ),
                        ),
                        child: ClipOval(
                          child: Image.asset(userAsset, fit: BoxFit.cover),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                username,
                                style: AppTextStyles.label.copyWith(
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '· $time',
                                style: AppTextStyles.body.copyWith(
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                          Text(
                            location,
                            style: AppTextStyles.body.copyWith(fontSize: 12),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                const Icon(Icons.more_horiz, color: AppColors.onSurfaceVariant),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: InkWell(
              onTap: onPostTap,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: AspectRatio(
                  aspectRatio: 1.08,
                  child: Image.asset(postAsset, fit: BoxFit.cover),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      liked ? Icons.favorite : Icons.favorite_border,
                      color: liked
                          ? AppColors.secondary
                          : AppColors.onBackground,
                      size: 21,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      likes,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 18),
                    const Icon(Icons.chat_bubble_outline, size: 21),
                    const SizedBox(width: 4),
                    Text(
                      comments,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 18),
                    const Icon(Icons.send_outlined, size: 21),
                    const Spacer(),
                    Icon(
                      saved ? Icons.bookmark : Icons.bookmark_border,
                      color: saved ? AppColors.primary : AppColors.onBackground,
                      size: 21,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                RichText(
                  text: TextSpan(
                    style: AppTextStyles.body.copyWith(
                      color: AppColors.onBackground,
                    ),
                    children: [
                      TextSpan(
                        text: '$username ',
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      TextSpan(text: caption),
                    ],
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

class _SuggestedCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final users = [
      (
        'assets/home_feed_mobile/image_2.png',
        'lucas.chen',
        'Followed by elena',
      ),
      ('assets/home_feed_mobile/image_4.png', 'marcus_v', 'New to Sharely'),
      ('assets/home_feed_mobile/image_5.png', 'sora.k', 'Suggested for you'),
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFAF8FC),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        children: [
          const Row(
            children: [
              Text(
                'Suggested for you',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
              ),
              Spacer(),
              Text(
                'See All',
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 150,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: users.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (_, index) {
                final user = users[index];
                return Container(
                  width: 136,
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.outlineVariant),
                  ),
                  child: Column(
                    children: [
                      ClipOval(
                        child: Image.asset(
                          user.$1,
                          width: 48,
                          height: 48,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        user.$2,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        user.$3,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 11,
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                      const Spacer(),
                      SizedBox(
                        width: double.infinity,
                        height: 30,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                          child: const Text('Follow'),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
