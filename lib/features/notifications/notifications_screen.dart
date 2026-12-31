import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/social_components.dart';
import 'requests_screen.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back),
        ),
        title: const Text(
          'Notifications',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (_) => const RequestsScreen())),
            child: const Text('Requests (3)'),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const _NotificationHeading('Today'),
          const SizedBox(height: 8),
          SocialCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                _NotificationTile(
                  avatar: 'image_1.png',
                  text: 'liked your photo.',
                  user: 'elena.studio',
                  time: '14m',
                  preview: 'image_2.png',
                ),
                const Divider(height: 1),
                _FollowNotification(
                  avatar: 'image_3.png',
                  user: 'marcus_v',
                  time: '1h',
                ),
                const Divider(height: 1),
                _NotificationTile(
                  avatar: 'image_4.png',
                  user: 'lucas.chen',
                  text: 'commented: "The warm reflections on the wet stone are unreal!"',
                  time: '3h',
                  preview: 'image_2.png',
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const _NotificationHeading('This Week'),
          const SizedBox(height: 8),
          SocialCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                _FollowNotification(
                  avatar: 'image_5.png',
                  user: 'sora.k',
                  time: '2d',
                ),
                const Divider(height: 1),
                _NotificationTile(
                  avatar: 'image_6.png',
                  user: 'noah.frames',
                  text: 'and 18 others liked your studio update.',
                  time: '4d',
                  preview: 'image_7.png',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NotificationHeading extends StatelessWidget {
  const _NotificationHeading(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
    );
  }
}

class _NotificationTile extends StatelessWidget {
  const _NotificationTile({
    required this.avatar,
    required this.user,
    required this.text,
    required this.time,
    this.preview,
  });

  final String avatar;
  final String user;
  final String text;
  final String time;
  final String? preview;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          SocialImage(
            '$_folder/$avatar',
            width: 40,
            height: 40,
            circular: true,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: const TextStyle(
                  color: AppColors.onBackground,
                  fontSize: 14,
                ),
                children: [
                  TextSpan(
                    text: '$user ',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  TextSpan(text: '$text  '),
                  TextSpan(
                    text: time,
                    style: const TextStyle(
                      color: AppColors.onSurfaceVariant,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (preview != null)
            SocialImage(
              '$_folder/$preview',
              width: 44,
              height: 44,
              borderRadius: 8,
            ),
        ],
      ),
    );
  }
}

class _FollowNotification extends StatefulWidget {
  const _FollowNotification({
    required this.avatar,
    required this.user,
    required this.time,
  });

  final String avatar;
  final String user;
  final String time;

  @override
  State<_FollowNotification> createState() => _FollowNotificationState();
}

class _FollowNotificationState extends State<_FollowNotification> {
  bool _following = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          SocialImage(
            'assets/reference/notifications_mobile/${widget.avatar}',
            width: 40,
            height: 40,
            circular: true,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text.rich(
              TextSpan(
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.onBackground,
                ),
                children: [
                  TextSpan(
                    text: '${widget.user} ',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const TextSpan(text: 'started following you. '),
                  TextSpan(
                    text: widget.time,
                    style: const TextStyle(
                      color: AppColors.onSurfaceVariant,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
          GradientActionButton(
            label: _following ? 'Following' : 'Follow back',
            compact: true,
            onPressed: () => setState(() => _following = !_following),
          ),
        ],
      ),
    );
  }
}

const _folder = 'assets/reference/notifications_mobile';
