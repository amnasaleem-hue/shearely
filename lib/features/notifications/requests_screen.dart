import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/social_components.dart';

class RequestsScreen extends StatefulWidget {
  const RequestsScreen({super.key});

  @override
  State<RequestsScreen> createState() => _RequestsScreenState();
}

class _RequestsScreenState extends State<RequestsScreen> {
  final _requests = <(String, String, String)>[
    ('image_1.png', 'lucas.chen', 'Lucas Chen · 8m'),
    ('image_2.png', 'sora.k', 'Sora Takahashi · 35m'),
  ];

  static const _folder = 'assets/reference/notifications_requests_mobile';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back),
        ),
        title: const Text(
          'Activity & Requests',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        ),
        actions: [
          TextButton(
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('All notifications marked read.')),
            ),
            child: const Text('Mark read'),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    const Flexible(
                      child: Text(
                        'Follow Requests',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 7,
                        vertical: 2,
                      ),
                      decoration: const BoxDecoration(
                        color: AppColors.secondary,
                        borderRadius: BorderRadius.all(Radius.circular(12)),
                      ),
                      child: Text(
                        '${_requests.length}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const Text(
                'Private account',
                style: TextStyle(
                  color: AppColors.onSurfaceVariant,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          SocialCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: _requests.asMap().entries.map((entry) {
                final item = entry.value;
                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        children: [
                          SocialImage(
                            '$_folder/${item.$1}',
                            width: 44,
                            height: 44,
                            circular: true,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.$2,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  item.$3,
                                  style: const TextStyle(
                                    color: AppColors.onSurfaceVariant,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            width: 132,
                            child: Row(
                              children: [
                                Expanded(
                                  child: GradientActionButton(
                                    label: 'Accept',
                                    compact: true,
                                    onPressed: () => setState(
                                      () => _requests.removeAt(entry.key),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Expanded(
                                  child: OutlinedButton(
                                    onPressed: () => setState(
                                      () => _requests.removeAt(entry.key),
                                    ),
                                    style: OutlinedButton.styleFrom(
                                      padding: EdgeInsets.zero,
                                      minimumSize: Size.zero,
                                      tapTargetSize:
                                          MaterialTapTargetSize.shrinkWrap,
                                    ),
                                    child: const Text('Delete'),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (entry.key < _requests.length - 1)
                      const Divider(height: 1),
                  ],
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Today',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          SocialCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                ListTile(
                  leading: const SocialImage(
                    'assets/reference/notifications_requests_mobile/image_3.png',
                    width: 40,
                    height: 40,
                    circular: true,
                  ),
                  title: const Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: 'elena.studio ',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                        TextSpan(text: 'liked your photo. 14m'),
                      ],
                    ),
                  ),
                  trailing: const SocialImage(
                    'assets/reference/notifications_requests_mobile/image_4.png',
                    width: 42,
                    height: 42,
                    borderRadius: 8,
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const SocialImage(
                    'assets/reference/notifications_requests_mobile/image_5.png',
                    width: 40,
                    height: 40,
                    circular: true,
                  ),
                  title: const Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: 'marcus_v ',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                        TextSpan(text: 'started following you. 1h'),
                      ],
                    ),
                  ),
                  trailing: const Text('Follow back'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
