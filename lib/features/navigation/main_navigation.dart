import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../explore/explore_screen.dart';
import '../home/home_feed_screen.dart';
import '../posts/create_post_screen.dart';
import '../profile/profile_screen.dart';
import '../reels/reels_screen.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _index = 0;

  void _openCreatePost() {
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (_) => const CreatePostScreen()));
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      const HomeFeedScreen(),
      const ExploreScreen(),
      const SizedBox.shrink(),
      const ReelsScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: Container(
        height: 74,
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: AppColors.outlineVariant)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _NavigationItem(
              icon: Icons.home,
              label: 'Home',
              selected: _index == 0,
              onTap: () => setState(() => _index = 0),
            ),
            _NavigationItem(
              icon: Icons.explore_outlined,
              label: 'Explore',
              selected: _index == 1,
              onTap: () => setState(() => _index = 1),
            ),
            GestureDetector(
              onTap: _openCreatePost,
              child: Container(
                width: 44,
                height: 44,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.primary, AppColors.secondary],
                  ),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.add, color: Colors.white),
              ),
            ),
            _NavigationItem(
              icon: Icons.smart_display_outlined,
              label: 'Reels',
              selected: _index == 3,
              onTap: () => setState(() => _index = 3),
            ),
            _NavigationItem(
              icon: Icons.person_outline,
              label: 'Profile',
              selected: _index == 4,
              onTap: () => setState(() => _index = 4),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavigationItem extends StatelessWidget {
  const _NavigationItem({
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
      borderRadius: BorderRadius.circular(20),
      child: SizedBox(
        width: 58,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 44,
              height: 28,
              decoration: BoxDecoration(
                color: selected ? const Color(0xFFEDE7F6) : Colors.transparent,
                borderRadius: BorderRadius.circular(16),
              ),
              alignment: Alignment.center,
              child: Icon(icon, size: 22, color: color),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                height: 14 / 12,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
