import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/social_components.dart';

class ReelsScreen extends StatefulWidget {
  const ReelsScreen({super.key});

  @override
  State<ReelsScreen> createState() => _ReelsScreenState();
}

class _ReelsScreenState extends State<ReelsScreen> {
  bool _soundOn = true;
  bool _liked = false;
  bool _saved = false;
  bool _following = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          const SocialImage(
            'assets/reference/reels_mobile/image_1.png',
            fit: BoxFit.cover,
          ),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0x55000000),
                  Colors.transparent,
                  Color(0xAA000000),
                ],
                stops: [0, 0.45, 1],
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: Column(
                children: [
                  Row(
                    children: [
                      const Text(
                        'Reels',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 21,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const Spacer(),
                      IconButton.filled(
                        onPressed: () => setState(() => _soundOn = !_soundOn),
                        style: IconButton.styleFrom(
                          backgroundColor: const Color(0x55000000),
                          foregroundColor: Colors.white,
                        ),
                        icon: Icon(
                          _soundOn ? Icons.volume_up : Icons.volume_off,
                        ),
                      ),
                      IconButton.filled(
                        onPressed: () {},
                        style: IconButton.styleFrom(
                          backgroundColor: const Color(0x55000000),
                          foregroundColor: Colors.white,
                        ),
                        icon: const Icon(Icons.camera_alt_outlined),
                      ),
                    ],
                  ),
                  const Spacer(),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const SocialImage(
                                  'assets/reference/reels_mobile/image_2.png',
                                  width: 36,
                                  height: 36,
                                  circular: true,
                                ),
                                const SizedBox(width: 8),
                                const Flexible(
                                  child: Text(
                                    '@lucas.chen',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 4),
                                TextButton(
                                  onPressed: () =>
                                      setState(() => _following = !_following),
                                  style: TextButton.styleFrom(
                                    foregroundColor: AppColors.onBackground,
                                    backgroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 4,
                                    ),
                                    minimumSize: Size.zero,
                                    tapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                    shape: const StadiumBorder(),
                                  ),
                                  child: Text(
                                    _following ? 'Following' : 'Follow',
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            const Text(
                              'Chasing the last 20 minutes of golden hour down Venice boardwalk.',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              '♫  Midnight Coastline · Tame Echoes',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        children: [
                          _ReelAction(
                            icon: _liked
                                ? Icons.favorite
                                : Icons.favorite_border,
                            label: '24.8K',
                            color: _liked ? AppColors.coral : Colors.white,
                            onTap: () => setState(() => _liked = !_liked),
                          ),
                          const SizedBox(height: 16),
                          const _ReelAction(
                            icon: Icons.chat_bubble_outline,
                            label: '412',
                          ),
                          const SizedBox(height: 16),
                          const _ReelAction(
                            icon: Icons.send_outlined,
                            label: 'Share',
                          ),
                          const SizedBox(height: 16),
                          _ReelAction(
                            icon: _saved
                                ? Icons.bookmark
                                : Icons.bookmark_border,
                            label: 'Save',
                            onTap: () => setState(() => _saved = !_saved),
                          ),
                        ],
                      ),
                    ],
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

class _ReelAction extends StatelessWidget {
  const _ReelAction({
    required this.icon,
    required this.label,
    this.color = Colors.white,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
