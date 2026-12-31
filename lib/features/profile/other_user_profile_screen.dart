import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

class OtherUserProfileScreen extends StatefulWidget {
  const OtherUserProfileScreen({super.key});

  @override
  State<OtherUserProfileScreen> createState() => _OtherUserProfileScreenState();
}

class _OtherUserProfileScreenState extends State<OtherUserProfileScreen> {
  bool _following = false;
  int _tab = 0;

  static const _folder = 'assets/other_user_profile_mobile';

  @override
  Widget build(BuildContext context) {
    final gridAssets = [
      '$_folder/image_2.png',
      '$_folder/image_3.png',
      '$_folder/image_4.png',
      '$_folder/image_5.png',
      '$_folder/image_6.png',
      '$_folder/image_7.png',
    ];

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back),
        ),
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '@noah.frames',
              style: TextStyle(
                color: AppColors.onBackground,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(width: 4),
            Icon(Icons.verified, size: 18, color: AppColors.primary),
          ],
        ),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.more_vert)),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              Container(
                width: 84,
                height: 84,
                padding: const EdgeInsets.all(3),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [AppColors.violet, AppColors.coral],
                  ),
                ),
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                  child: ClipOval(
                    child: Image.asset(
                      '$_folder/image_1.png',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              const Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _ProfileStat(value: '124', label: 'posts'),
                    _ProfileStat(value: '38.4K', label: 'followers'),
                    _ProfileStat(value: '512', label: 'following'),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'Noah Brooks',
            style: AppTextStyles.label.copyWith(fontSize: 16),
          ),
          const SizedBox(height: 4),
          Text(
            'Travel & street photographer documenting quiet dusk light from Kyoto to Big Sur. Shooting 35mm & medium format.',
            style: AppTextStyles.body.copyWith(
              color: AppColors.onBackground,
              height: 20 / 14,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'noahframes.studio',
            style: AppTextStyles.label.copyWith(
              color: AppColors.primary,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Followed by elena.studio, lucas.chen and 14 others',
            style: AppTextStyles.body.copyWith(fontSize: 12),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: _following
                        ? null
                        : const LinearGradient(
                            colors: [AppColors.primary, AppColors.secondary],
                          ),
                    color: _following ? Colors.white : null,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: OutlinedButton(
                    onPressed: () => setState(() => _following = !_following),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: _following
                          ? AppColors.onBackground
                          : Colors.white,
                      side: _following
                          ? const BorderSide(color: AppColors.outlineVariant)
                          : BorderSide.none,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                    ),
                    child: Text(_following ? 'Following' : 'Follow'),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                  ),
                  child: const Text('Message'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 82,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _OtherHighlight(
                  asset: '$_folder/image_2.png',
                  label: 'Kyoto Dusk',
                ),
                const SizedBox(width: 16),
                _OtherHighlight(
                  asset: '$_folder/image_3.png',
                  label: 'Big Sur',
                ),
                const SizedBox(width: 16),
                _OtherHighlight(
                  asset: '$_folder/image_4.png',
                  label: 'Rainy Streets',
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Container(
            height: 44,
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: AppColors.outlineVariant)),
            ),
            child: Row(
              children: [
                _OtherProfileTab(
                  icon: Icons.grid_on,
                  label: 'Posts',
                  selected: _tab == 0,
                  onTap: () => setState(() => _tab = 0),
                ),
                _OtherProfileTab(
                  icon: Icons.smart_display_outlined,
                  label: 'Reels',
                  selected: _tab == 1,
                  onTap: () => setState(() => _tab = 1),
                ),
                _OtherProfileTab(
                  icon: Icons.person_pin_outlined,
                  label: 'Tagged',
                  selected: _tab == 2,
                  onTap: () => setState(() => _tab = 2),
                ),
              ],
            ),
          ),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: gridAssets.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 4,
              crossAxisSpacing: 4,
            ),
            itemBuilder: (_, index) {
              return ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: Image.asset(gridAssets[index], fit: BoxFit.cover),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _ProfileStat extends StatelessWidget {
  const _ProfileStat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: AppColors.onBackground,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            color: AppColors.onSurfaceVariant,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}

class _OtherHighlight extends StatelessWidget {
  const _OtherHighlight({required this.asset, required this.label});

  final String asset;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 58,
          height: 58,
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.outlineVariant),
          ),
          child: ClipOval(child: Image.asset(asset, fit: BoxFit.cover)),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}

class _OtherProfileTab extends StatelessWidget {
  const _OtherProfileTab({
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
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Container(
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
              Icon(icon, size: 18, color: color),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
