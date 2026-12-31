import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/social_components.dart';
import 'search_users_screen.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final _search = TextEditingController();
  int _category = 0;
  final _categories = const [
    'For You',
    'Photography',
    'Architecture',
    'Travel',
    'Lifestyle',
  ];

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _openSearch() {
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (_) => const SearchUsersScreen()));
  }

  @override
  Widget build(BuildContext context) {
    const folder = 'assets/reference/explore_mobile';
    const left = [
      ('image_1.png', 228.0),
      ('image_2.png', 166.0),
      ('image_3.png', 214.0),
    ];
    const right = [
      ('image_4.png', 164.0),
      ('image_5.png', 224.0),
      ('image_6.png', 214.0),
    ];

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: SearchField(
                controller: _search,
                hint: 'Search creators, photos, reels...',
                readOnly: true,
                onTap: _openSearch,
              ),
            ),
            SizedBox(
              height: 40,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                itemCount: _categories.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (_, index) => ChoiceChip(
                  label: Text(_categories[index]),
                  selected: _category == index,
                  onSelected: (_) => setState(() => _category = index),
                  selectedColor: AppColors.primary,
                  backgroundColor: const Color(0xFFF4F0F9),
                  labelStyle: TextStyle(
                    color: _category == index
                        ? Colors.white
                        : AppColors.onBackground,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                  showCheckmark: false,
                ),
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 18),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        children: left
                            .map(
                              (item) => Padding(
                                padding: const EdgeInsets.only(bottom: 8),
                                child: _ExploreTile(
                                  asset: '$folder/${item.$1}',
                                  height: item.$2,
                                  onTap: _openSearch,
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        children: right
                            .map(
                              (item) => Padding(
                                padding: const EdgeInsets.only(bottom: 8),
                                child: _ExploreTile(
                                  asset: '$folder/${item.$1}',
                                  height: item.$2,
                                  onTap: _openSearch,
                                  hasReel:
                                      item.$1 == 'image_4.png' ||
                                      item.$1 == 'image_6.png',
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ExploreTile extends StatelessWidget {
  const _ExploreTile({
    required this.asset,
    required this.height,
    required this.onTap,
    this.hasReel = false,
  });

  final String asset;
  final double height;
  final VoidCallback onTap;
  final bool hasReel;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Stack(
        children: [
          SocialImage(asset, height: height, borderRadius: 20),
          if (hasReel)
            const Positioned(
              top: 10,
              right: 10,
              child: CircleAvatar(
                radius: 14,
                backgroundColor: Color(0x88000000),
                child: Icon(Icons.play_arrow, color: Colors.white, size: 18),
              ),
            ),
        ],
      ),
    );
  }
}
