import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/social_components.dart';

class PostDetailScreen extends StatefulWidget {
  const PostDetailScreen({super.key});

  @override
  State<PostDetailScreen> createState() => _PostDetailScreenState();
}

class _PostDetailScreenState extends State<PostDetailScreen> {
  final _comment = TextEditingController();
  bool _liked = true;
  bool _saved = false;
  final List<String> _comments = [
    'elena.studio|The warm glow on the stone path is unreal. What lens did you shoot this on?|1h · 14 likes',
    'lucas.chen|Bookmarking this spot for my trip in November!|42m · 5 likes',
    'sora.k|Pure calm. Love the composition.|19m · 2 likes',
  ];

  @override
  void dispose() {
    _comment.dispose();
    super.dispose();
  }

  void _sendComment() {
    final text = _comment.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _comments.add('maya.lin|$text|now · 0 likes');
      _comment.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back),
        ),
        title: const Text(
          'Post',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        ),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.more_horiz)),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                ListTile(
                  leading: const SocialImage(
                    'assets/reference/post_detail_modal_mobile/image_1.png',
                    width: 40,
                    height: 40,
                    circular: true,
                  ),
                  title: const Text(
                    'noah.frames',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: const Text('Arashiyama, Kyoto'),
                  trailing: OutlinedButton(
                    onPressed: () {},
                    child: const Text('Following'),
                  ),
                ),
                const SocialImage(
                  'assets/reference/post_detail_modal_mobile/image_2.png',
                  width: double.infinity,
                  height: 340,
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          IconButton(
                            visualDensity: VisualDensity.compact,
                            onPressed: () => setState(() => _liked = !_liked),
                            icon: Icon(
                              _liked ? Icons.favorite : Icons.favorite_border,
                              color: _liked
                                  ? AppColors.secondary
                                  : AppColors.onBackground,
                            ),
                          ),
                          IconButton(
                            visualDensity: VisualDensity.compact,
                            onPressed: () {},
                            icon: const Icon(Icons.chat_bubble_outline),
                          ),
                          IconButton(
                            visualDensity: VisualDensity.compact,
                            onPressed: () {},
                            icon: const Icon(Icons.send_outlined),
                          ),
                          const Spacer(),
                          IconButton(
                            visualDensity: VisualDensity.compact,
                            onPressed: () => setState(() => _saved = !_saved),
                            icon: Icon(
                              _saved ? Icons.bookmark : Icons.bookmark_border,
                            ),
                          ),
                        ],
                      ),
                      const Row(
                        children: [
                          Text(
                            '1,428 likes',
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                          Spacer(),
                          Text(
                            '2 hours ago',
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      RichText(
                        text: TextSpan(
                          style: AppTextStyles.body.copyWith(
                            color: AppColors.onBackground,
                          ),
                          children: const [
                            TextSpan(
                              text: 'noah.frames  ',
                              style: TextStyle(fontWeight: FontWeight.w700),
                            ),
                            TextSpan(
                              text: 'Caught the lanterns flickering on right after a warm evening shower in Kyoto. Nothing beats wet cobblestones at dusk.',
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                  child: Text(
                    'Comments (${64 + _comments.length - 3})',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
                ..._comments.map((comment) {
                  final parts = comment.split('|');
                  final asset = parts[0] == 'elena.studio'
                      ? 'image_3.png'
                      : parts[0] == 'lucas.chen'
                      ? 'image_4.png'
                      : parts[0] == 'sora.k'
                      ? 'image_5.png'
                      : 'image_6.png';
                  return ListTile(
                    dense: true,
                    leading: SocialImage(
                      'assets/reference/post_detail_modal_mobile/$asset',
                      width: 32,
                      height: 32,
                      circular: true,
                    ),
                    title: RichText(
                      text: TextSpan(
                        style: AppTextStyles.body.copyWith(
                          color: AppColors.onBackground,
                        ),
                        children: [
                          TextSpan(
                            text: '${parts[0]}  ',
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          TextSpan(text: parts[1]),
                        ],
                      ),
                    ),
                    subtitle: Text(parts[2]),
                    trailing: IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.favorite_border, size: 18),
                    ),
                  );
                }),
              ],
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
              child: Row(
                children: [
                  const SocialImage(
                    'assets/reference/post_detail_modal_mobile/image_6.png',
                    width: 34,
                    height: 34,
                    circular: true,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: _comment,
                      decoration: const InputDecoration(
                        hintText: 'Add a comment...',
                        isDense: true,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: _sendComment,
                    child: const Text('Post'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
