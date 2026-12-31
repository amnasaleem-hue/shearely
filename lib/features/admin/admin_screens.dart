import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/social_components.dart';

class AdminOverviewScreen extends StatefulWidget {
  const AdminOverviewScreen({super.key});

  @override
  State<AdminOverviewScreen> createState() => _AdminOverviewScreenState();
}

class _AdminOverviewScreenState extends State<AdminOverviewScreen> {
  String _range = '7D';

  @override
  Widget build(BuildContext context) {
    return AdminShell(
      selected: 0,
      title: 'Sharely',
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const ScreenHeading(
            'Platform Overview',
            subtitle:
                'Community growth, content volume, and moderation health.',
          ),
          const SizedBox(height: 16),
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: const Color(0xFFF4F0F9),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: ['7D', '30D', '90D'].map((range) {
                    final selected = _range == range;
                    return TextButton(
                      onPressed: () => setState(() => _range = range),
                      style: TextButton.styleFrom(
                        backgroundColor: selected
                            ? Colors.white
                            : Colors.transparent,
                        foregroundColor: AppColors.onBackground,
                        minimumSize: Size.zero,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: Text(range),
                    );
                  }).toList(),
                ),
              ),
              GradientActionButton(
                label: 'Review 14 Reports',
                compact: true,
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const AdminModerationScreen(),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _MetricCard(
                label: 'Total Users',
                value: '148,920',
                change: '+12.4%',
                icon: Icons.people_outline,
              ),
              _MetricCard(
                label: 'Total Posts',
                value: '1,284,510',
                change: '+8.9%',
                icon: Icons.photo_library_outlined,
              ),
              _MetricCard(
                label: 'Total Reels',
                value: '342,180',
                change: '+19.2%',
                icon: Icons.smart_display_outlined,
              ),
              _MetricCard(
                label: 'Open Reports',
                value: '14',
                change: '6 urgent',
                icon: Icons.flag_outlined,
                urgent: true,
              ),
            ],
          ),
          const SizedBox(height: 16),
          SocialCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Community Growth',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 4),
                const Row(
                  children: [
                    _LegendDot(color: AppColors.coral, label: 'Posts & Reels'),
                    SizedBox(width: 14),
                    _LegendDot(color: Color(0xFFE9DEF4), label: 'New Signups'),
                  ],
                ),
                const SizedBox(height: 20),
                SizedBox(
                  height: 130,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(7, (index) {
                      const bars = [55.0, 68.0, 78.0, 70.0, 94.0, 102.0, 98.0];
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Container(
                                width: 9,
                                height: bars[index],
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    begin: Alignment.bottomCenter,
                                    end: Alignment.topCenter,
                                    colors: [
                                      AppColors.primary,
                                      AppColors.coral,
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                              ),
                              const SizedBox(width: 3),
                              Container(
                                width: 9,
                                height: bars[index] * .62,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFE9DEF4),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            [
                              'Mon',
                              'Tue',
                              'Wed',
                              'Thu',
                              'Fri',
                              'Sat',
                              'Sun',
                            ][index],
                            style: const TextStyle(fontSize: 11),
                          ),
                        ],
                      );
                    }),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SocialCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Moderation & Health',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const AdminModerationScreen(),
                        ),
                      ),
                      child: const Text('Configure'),
                    ),
                  ],
                ),
                const Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _HealthTile(label: 'System Uptime', value: '99.98%'),
                    _HealthTile(label: 'Active Sessions', value: '18,430'),
                    _HealthTile(label: 'Avg. Response', value: '142 ms'),
                    _HealthTile(label: 'Reports Resolved', value: '96.4%'),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SocialCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                ListTile(
                  title: const Text(
                    'Recent Admin Activity',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  trailing: TextButton(
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const AdminUsersScreen(),
                      ),
                    ),
                    child: const Text('View all'),
                  ),
                ),
                const Divider(height: 1),
                _AdminActivity(
                  asset: 'assets/reference/admin_overview_mobile/image_2.png',
                  text: '@elena.studio was verified as a Creator',
                  time: '12m ago',
                  badge: 'Verified',
                ),
                const _AdminActivity(
                  asset: 'assets/reference/admin_overview_mobile/image_3.png',
                  text: 'Spam comment on @marcus.k’s post removed',
                  time: '38m ago',
                  badge: 'Removed',
                ),
                const _AdminActivity(
                  asset: 'assets/reference/admin_overview_mobile/image_4.png',
                  text: 'Reel by @sora.motion cleared copyright review',
                  time: '1h ago',
                  badge: 'Cleared',
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}

class AdminUsersScreen extends StatefulWidget {
  const AdminUsersScreen({super.key});

  @override
  State<AdminUsersScreen> createState() => _AdminUsersScreenState();
}

class _AdminUsersScreenState extends State<AdminUsersScreen> {
  final _search = TextEditingController();
  final _users = <_AdminUser>[
    _AdminUser(
      'image_2.png',
      'Noah Park',
      '@noah.frames',
      'noah@parkframes.io',
      'Creator',
    ),
    _AdminUser(
      'image_3.png',
      'Elena Rostova',
      '@elena.studio',
      'elena@rostovastudio.com',
      'Creator',
    ),
    _AdminUser(
      'image_4.png',
      'Lucas Meyer',
      '@lucas.creates',
      'lucas@meyerdesign.de',
      'Admin',
    ),
    _AdminUser(
      'image_5.png',
      'Sora Takahashi',
      '@sora.motion',
      'sora@motiontokyo.jp',
      'User',
    ),
    _AdminUser(
      'image_6.png',
      'Marcus Vance',
      '@marcus.k',
      'marcus@vancephoto.co',
      'User',
      blocked: true,
    ),
  ];

  String _status = 'All Statuses';
  String _role = 'All Roles';
  static const _folder = 'assets/reference/admin_user_management_mobile';

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _message(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final visible = _users.where((user) {
      final matchesSearch = '${user.name} ${user.handle} ${user.email}'
          .toLowerCase()
          .contains(_search.text.toLowerCase());
      final matchesStatus =
          _status == 'All Statuses' ||
          (_status == 'Blocked' ? user.blocked : !user.blocked);
      final matchesRole = _role == 'All Roles' || user.role == _role;
      return matchesSearch && matchesStatus && matchesRole;
    }).toList();

    return AdminShell(
      selected: 1,
      title: 'Users',
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const ScreenHeading(
            'User Management',
            subtitle: 'Accounts, verification, roles, and blocks.',
          ),
          const SizedBox(height: 16),
          SearchField(
            controller: _search,
            hint: 'Search name, @username, or email...',
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<String>(
                  initialValue: _status,
                  isExpanded: true,
                  items: const [
                    DropdownMenuItem(
                      value: 'All Statuses',
                      child: Text('All Statuses'),
                    ),
                    DropdownMenuItem(value: 'Active', child: Text('Active')),
                    DropdownMenuItem(value: 'Blocked', child: Text('Blocked')),
                  ],
                  onChanged: (value) =>
                      setState(() => _status = value ?? _status),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: DropdownButtonFormField<String>(
                  initialValue: _role,
                  isExpanded: true,
                  items: const [
                    DropdownMenuItem(
                      value: 'All Roles',
                      child: Text('All Roles'),
                    ),
                    DropdownMenuItem(value: 'Creator', child: Text('Creator')),
                    DropdownMenuItem(value: 'Admin', child: Text('Admin')),
                    DropdownMenuItem(value: 'User', child: Text('User')),
                  ],
                  onChanged: (value) => setState(() => _role = value ?? _role),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...visible.map(
            (user) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: SocialCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        SocialImage(
                          '$_folder/${user.avatar}',
                          width: 44,
                          height: 44,
                          circular: true,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Flexible(
                                    child: Text(
                                      user.name,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                  if (user.verified)
                                    const Icon(
                                      Icons.verified,
                                      color: AppColors.primary,
                                      size: 15,
                                    ),
                                ],
                              ),
                              Text(
                                '${user.handle} · ${user.created}',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppColors.onSurfaceVariant,
                                ),
                              ),
                              Text(
                                user.email,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppColors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            _StatusBadge(
                              user.blocked ? 'Blocked' : 'Active',
                              urgent: user.blocked,
                            ),
                            const SizedBox(height: 4),
                            _StatusBadge(user.role),
                          ],
                        ),
                      ],
                    ),
                    const Divider(height: 18),
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: [
                        _AdminButton(
                          label: 'View',
                          onPressed: () => _message('Viewing ${user.name}'),
                        ),
                        _AdminButton(
                          label: user.blocked ? 'Unblock' : 'Block',
                          primary: user.blocked,
                          onPressed: () =>
                              setState(() => user.blocked = !user.blocked),
                        ),
                        _AdminButton(
                          label: user.verified ? 'Verified' : 'Verify',
                          primary: user.verified,
                          onPressed: () =>
                              setState(() => user.verified = !user.verified),
                        ),
                        _AdminButton(
                          label: user.role == 'Admin'
                              ? 'Remove Admin'
                              : 'Make Admin',
                          primary: user.role == 'Admin',
                          onPressed: () => setState(
                            () => user.role = user.role == 'Admin'
                                ? 'User'
                                : 'Admin',
                          ),
                        ),
                        _AdminButton(
                          label: 'Delete',
                          danger: true,
                          onPressed: () => setState(() => _users.remove(user)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (visible.isEmpty)
            const Padding(
              padding: EdgeInsets.all(24),
              child: Text('No users match these filters.'),
            ),
        ],
      ),
    );
  }
}

class AdminModerationScreen extends StatefulWidget {
  const AdminModerationScreen({super.key});

  @override
  State<AdminModerationScreen> createState() => _AdminModerationScreenState();
}

class _AdminModerationScreenState extends State<AdminModerationScreen> {
  final _search = TextEditingController();
  int _tab = 0;
  final _removed = <String>{};

  static const _entries = [
    _ModerationEntry(
      'image_2.png',
      'image_3.png',
      '@noah.frames',
      'Golden hour lantern reflections along the quiet alleys of Kyoto.',
      'Dec 29, 2026',
      'Published',
      0,
    ),
    _ModerationEntry(
      'image_4.png',
      'image_5.png',
      '@elena.studio',
      'Morning pour-over ritual before opening the design studio.',
      'Dec 28, 2026',
      'Published',
      0,
    ),
    _ModerationEntry(
      'image_6.png',
      'image_7.png',
      '@lucas.creates',
      'Brutalist concrete curves catching afternoon shadows in Berlin.',
      'Dec 27, 2026',
      'Auto-flagged',
      0,
    ),
    _ModerationEntry(
      'image_8.png',
      'image_9.png',
      '@sora.motion',
      'Sunset skate session at the waterfront.',
      'Dec 27, 2026',
      'Published',
      1,
    ),
    _ModerationEntry(
      'image_10.png',
      'image_3.png',
      '@noah.frames',
      'Coastal cliffs and ocean spray in the last light.',
      'Dec 26, 2026',
      'Published',
      1,
    ),
    _ModerationEntry(
      '',
      'image_11.png',
      '@marcus.k',
      'This lens changed the way I shoot at night.',
      'Dec 26, 2026',
      'Reported',
      2,
    ),
    _ModerationEntry(
      '',
      'image_7.png',
      '@lucas.creates',
      'Use my link for a free giveaway!',
      'Dec 25, 2026',
      'Reported',
      2,
    ),
  ];

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const folder = 'assets/reference/admin_content_moderation_mobile';
    final visible = _entries.where((entry) {
      return entry.type == _tab &&
          !_removed.contains(entry.author + entry.date) &&
          '${entry.author} ${entry.text}'.toLowerCase().contains(
            _search.text.toLowerCase(),
          );
    }).toList();

    return AdminShell(
      selected: 2,
      title: 'Moderation',
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const ScreenHeading(
            'Content Moderation',
            subtitle: 'Inspect and moderate posts, reels, and comments.',
          ),
          const SizedBox(height: 16),
          SearchField(
            controller: _search,
            hint: 'Filter by @author or keyword...',
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              _ModerationTab(
                label: 'Posts',
                count: '1.28M',
                selected: _tab == 0,
                onTap: () => setState(() => _tab = 0),
              ),
              _ModerationTab(
                label: 'Reels',
                count: '342k',
                selected: _tab == 1,
                onTap: () => setState(() => _tab = 1),
              ),
              _ModerationTab(
                label: 'Comments',
                count: '4.9M',
                selected: _tab == 2,
                onTap: () => setState(() => _tab = 2),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...visible.map(
            (entry) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: SocialCard(
                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (entry.image.isNotEmpty)
                          SocialImage(
                            '$folder/${entry.image}',
                            width: entry.type == 1 ? 52 : 64,
                            height: 72,
                            borderRadius: 8,
                          ),
                        if (entry.image.isNotEmpty) const SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  SocialImage(
                                    '$folder/${entry.avatar}',
                                    width: 24,
                                    height: 24,
                                    circular: true,
                                  ),
                                  const SizedBox(width: 6),
                                  Expanded(
                                    child: Text(
                                      entry.author,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w700,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  _StatusBadge(
                                    entry.status,
                                    urgent: entry.status != 'Published',
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(
                                entry.text,
                                style: const TextStyle(fontSize: 12),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                entry.date,
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: AppColors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 18),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        OutlinedButton(
                          onPressed: () => ScaffoldMessenger.of(context)
                              .showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Opened content from ${entry.author}.',
                                  ),
                                ),
                              ),
                          child: const Text('View'),
                        ),
                        const SizedBox(width: 8),
                        TextButton(
                          onPressed: () => setState(
                            () => _removed.add(entry.author + entry.date),
                          ),
                          style: TextButton.styleFrom(
                            backgroundColor: const Color(0xFFFFDAD6),
                            foregroundColor: const Color(0xFF93000A),
                          ),
                          child: const Text('Delete'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (visible.isEmpty)
            const Padding(
              padding: EdgeInsets.all(24),
              child: Text('No content matches this filter.'),
            ),
        ],
      ),
    );
  }
}

class AdminShell extends StatelessWidget {
  const AdminShell({
    super.key,
    required this.selected,
    required this.title,
    required this.child,
  });

  final int selected;
  final String title;
  final Widget child;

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
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.violet, AppColors.coral],
                ),
                borderRadius: BorderRadius.all(Radius.circular(8)),
              ),
              alignment: Alignment.center,
              child: const Text(
                'S',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: AppColors.onBackground,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
        actions: [
          OutlinedButton(
            onPressed: () => Navigator.of(context).maybePop(),
            child: const Text('← App'),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: SocialImage(
              'assets/reference/admin_overview_mobile/image_1.png',
              width: 32,
              height: 32,
              circular: true,
            ),
          ),
        ],
      ),
      body: child,
      bottomNavigationBar: Container(
        height: 66,
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: AppColors.outlineVariant)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _AdminNavItem(
              icon: Icons.grid_view_outlined,
              label: 'Overview',
              selected: selected == 0,
              onTap: () => _go(context, const AdminOverviewScreen()),
            ),
            _AdminNavItem(
              icon: Icons.people_outline,
              label: 'Users',
              selected: selected == 1,
              onTap: () => _go(context, const AdminUsersScreen()),
            ),
            _AdminNavItem(
              icon: Icons.fact_check_outlined,
              label: 'Moderate',
              selected: selected == 2,
              onTap: () => _go(context, const AdminModerationScreen()),
            ),
            _AdminNavItem(
              icon: Icons.flag_outlined,
              label: 'Reports',
              selected: false,
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const AdminModerationScreen(),
                ),
              ),
            ),
            _AdminNavItem(
              icon: Icons.settings_outlined,
              label: 'Settings',
              selected: false,
              onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Admin settings are not part of this demo.'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _go(BuildContext context, Widget page) {
    if (selected ==
        (page is AdminOverviewScreen
            ? 0
            : page is AdminUsersScreen
            ? 1
            : 2)) {
      return;
    }
    Navigator.of(context)
        .pushReplacement(MaterialPageRoute(builder: (_) => page));
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.label,
    required this.value,
    required this.change,
    required this.icon,
    this.urgent = false,
  });

  final String label;
  final String value;
  final String change;
  final IconData icon;
  final bool urgent;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: (MediaQuery.sizeOf(context).width - 40) / 2,
      child: SocialCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    label,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                ),
                Icon(
                  icon,
                  size: 16,
                  color: urgent ? AppColors.secondary : AppColors.primary,
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              value,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 4),
            _StatusBadge(change, urgent: urgent),
          ],
        ),
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  const _LegendDot({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(radius: 4, backgroundColor: color),
        const SizedBox(width: 5),
        Text(label, style: const TextStyle(fontSize: 11)),
      ],
    );
  }
}

class _HealthTile extends StatelessWidget {
  const _HealthTile({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: (MediaQuery.sizeOf(context).width - 80) / 2,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: const Color(0xFFFAF8FC),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 11,
                color: AppColors.onSurfaceVariant,
              ),
            ),
            Text(
              value,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
            ),
          ],
        ),
      ),
    );
  }
}

class _AdminActivity extends StatelessWidget {
  const _AdminActivity({
    required this.asset,
    required this.text,
    required this.time,
    required this.badge,
  });

  final String asset;
  final String text;
  final String time;
  final String badge;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      dense: true,
      leading: SocialImage(asset, width: 36, height: 36, circular: true),
      title: Text(text, style: const TextStyle(fontSize: 12)),
      subtitle: Text('$badge · $time'),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge(this.label, {this.urgent = false});

  final String label;
  final bool urgent;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 3),
      decoration: BoxDecoration(
        color: urgent ? const Color(0xFFFFECED) : const Color(0xFFF4F0F9),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: urgent ? AppColors.secondary : AppColors.onSurfaceVariant,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _AdminButton extends StatelessWidget {
  const _AdminButton({
    required this.label,
    required this.onPressed,
    this.primary = false,
    this.danger = false,
  });

  final String label;
  final VoidCallback onPressed;
  final bool primary;
  final bool danger;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: danger
            ? AppColors.secondary
            : primary
            ? AppColors.primary
            : AppColors.onBackground,
        backgroundColor: danger
            ? const Color(0xFFFFDAD6)
            : primary
            ? const Color(0xFFF4F0F9)
            : Colors.white,
        side: const BorderSide(color: AppColors.outlineVariant),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      child: Text(label, style: const TextStyle(fontSize: 11)),
    );
  }
}

class _AdminNavItem extends StatelessWidget {
  const _AdminNavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.primary : AppColors.onSurfaceVariant;
    return InkWell(
      onTap: onTap,
      child: SizedBox(
        width: 64,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 21, color: color),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 10,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AdminUser {
  _AdminUser(
    this.avatar,
    this.name,
    this.handle,
    this.email,
    this.role, {
    this.blocked = false,
  });

  final String avatar;
  final String name;
  final String handle;
  final String email;
  final String created = 'Mar 14, 2024';
  String role;
  bool blocked;
  bool verified = true;
}

class _ModerationEntry {
  const _ModerationEntry(
    this.image,
    this.avatar,
    this.author,
    this.text,
    this.date,
    this.status,
    this.type,
  );

  final String image;
  final String avatar;
  final String author;
  final String text;
  final String date;
  final String status;
  final int type;
}

class _ModerationTab extends StatelessWidget {
  const _ModerationTab({
    required this.label,
    required this.count,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final String count;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Container(
          height: 40,
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: selected ? AppColors.primary : Colors.transparent,
                width: 2,
              ),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: selected
                        ? AppColors.onBackground
                        : AppColors.onSurfaceVariant,
                  ),
                ),
              ),
              const SizedBox(width: 4),
              _StatusBadge(count),
            ],
          ),
        ),
      ),
    );
  }
}
