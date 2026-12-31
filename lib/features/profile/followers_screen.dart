import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/social_components.dart';

class FollowersScreen extends StatefulWidget {
  const FollowersScreen({super.key, this.initialTab = 0});

  final int initialTab;

  @override
  State<FollowersScreen> createState() => _FollowersScreenState();
}

class _FollowersScreenState extends State<FollowersScreen> {
  late int _tab;
  final _search = TextEditingController();
  final _following = <String, bool>{
    'elena.studio': true,
    'marcus_v': false,
    'sora.k': false,
    'noah.frames': true,
    'lucas.chen': false,
  };
  final _removed = <String>{};

  static const _users = [
    ('image_1.png', 'elena.studio', 'Elena Vance'),
    ('image_2.png', 'marcus_v', 'Marcus Webb'),
    ('image_3.png', 'sora.k', 'Sora Takahashi'),
    ('image_4.png', 'noah.frames', 'Noah Brooks'),
    ('image_5.png', 'lucas.chen', 'Lucas Chen'),
  ];

  @override
  void initState() {
    super.initState();
    _tab = widget.initialTab;
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const folder = 'assets/reference/followers_following_mobile';
    final visible = _users.where((user) {
      return !_removed.contains(user.$2) &&
          ('${user.$2} ${user.$3}').toLowerCase().contains(
            _search.text.toLowerCase(),
          );
    }).toList();

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back),
        ),
        title: const Text(
          '@maya.lin',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(49),
          child: Row(
            children: [
              _FollowerTab(
                label: 'Followers · 100',
                selected: _tab == 0,
                onTap: () => setState(() => _tab = 0),
              ),
              _FollowerTab(
                label: 'Following · 386',
                selected: _tab == 1,
                onTap: () => setState(() => _tab = 1),
              ),
            ],
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: SearchField(
              controller: _search,
              hint: 'Search followers or following...',
              onChanged: (_) => setState(() {}),
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: ListView.separated(
              itemCount: visible.length,
              separatorBuilder: (_, _) => const Divider(height: 1),
              itemBuilder: (_, index) {
                final user = visible[index];
                final follows = _following[user.$2] ?? false;
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  child: Row(
                    children: [
                      SocialImage(
                        '$folder/${user.$1}',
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
                              user.$2,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              user.$3,
                              style: const TextStyle(
                                color: AppColors.onSurfaceVariant,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (follows)
                        OutlinedButton(
                          onPressed: () =>
                              setState(() => _following[user.$2] = false),
                          child: const Text('Following'),
                        )
                      else
                        GradientActionButton(
                          label:
                              user.$2 == 'marcus_v' || user.$2 == 'lucas.chen'
                              ? 'Follow Back'
                              : 'Follow',
                          compact: true,
                          onPressed: () =>
                              setState(() => _following[user.$2] = true),
                        ),
                      TextButton(
                        onPressed: () => setState(() => _removed.add(user.$2)),
                        child: Text(
                          follows ? 'Unfollow' : 'Remove',
                          style: TextStyle(
                            color: follows
                                ? Colors.red.shade700
                                : AppColors.onSurfaceVariant,
                            fontSize: 12,
                          ),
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

class _FollowerTab extends StatelessWidget {
  const _FollowerTab({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Container(
          height: 49,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: selected ? AppColors.primary : Colors.transparent,
                width: 2,
              ),
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: selected ? AppColors.primary : AppColors.onSurfaceVariant,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
