import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/social_components.dart';

class SearchUsersScreen extends StatefulWidget {
  const SearchUsersScreen({super.key});

  @override
  State<SearchUsersScreen> createState() => _SearchUsersScreenState();
}

class _SearchUsersScreenState extends State<SearchUsersScreen> {
  final _search = TextEditingController(text: 'studio');
  int _filter = 0;
  final _filters = const ['All Results', 'People', 'Photos', 'Tags'];
  final _follow = <String, bool>{
    'elena.studio': true,
    'noah.frames': false,
    'sora.k': false,
    'lucas.chen': false,
  };

  static const _people = [
    ('image_1.png', 'elena.studio', 'Elena Vance · 22.8K', true),
    ('image_2.png', 'noah.frames', 'Noah Brooks · 38.4K', true),
    ('image_3.png', 'sora.k', 'Sora Takahashi · 9.1K', false),
    ('image_4.png', 'lucas.chen', 'Lucas Chen · 11.4K', false),
  ];

  static const _photos = ['image_5.png', 'image_6.png', 'image_7.png'];

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const folder = 'assets/reference/explore_search_users_mobile';
    final showPeople = _filter == 0 || _filter == 1;
    final showPhotos = _filter == 0 || _filter == 2;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back),
        ),
        titleSpacing: 0,
        title: SearchField(
          controller: _search,
          hint: 'Search creators, photos, tags...',
        ),
        actions: [
          IconButton(
            onPressed: () => _search.clear(),
            icon: const Icon(Icons.close),
          ),
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 44,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: _filters.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (_, index) => ChoiceChip(
                label: Text(_filters[index]),
                selected: _filter == index,
                onSelected: (_) => setState(() => _filter = index),
                selectedColor: AppColors.primary,
                backgroundColor: const Color(0xFFF4F0F9),
                labelStyle: TextStyle(
                  color: _filter == index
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
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (showPeople) ...[
                  const Row(
                    children: [
                      Text(
                        'People',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Spacer(),
                      Text(
                        '4 matching',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  SocialCard(
                    padding: EdgeInsets.zero,
                    child: Column(
                      children: _people.map((person) {
                        final name = person.$2;
                        final following = _follow[name] ?? false;
                        final action = name == 'sora.k' && following
                            ? 'Follow Back'
                            : following
                            ? 'Following'
                            : 'Follow';
                        return Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 12,
                              ),
                              child: Row(
                                children: [
                                  SocialImage(
                                    '$folder/${person.$1}',
                                    width: 44,
                                    height: 44,
                                    circular: true,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Flexible(
                                              child: Text(
                                                name,
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: const TextStyle(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                              ),
                                            ),
                                            if (person.$4) ...[
                                              const SizedBox(width: 4),
                                              const Icon(
                                                Icons.verified,
                                                size: 14,
                                                color: AppColors.primary,
                                              ),
                                            ],
                                          ],
                                        ),
                                        Text(
                                          person.$3,
                                          style: const TextStyle(
                                            fontSize: 12,
                                            color: AppColors.onSurfaceVariant,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    width: 96,
                                    child: following
                                        ? OutlinedButton(
                                            onPressed: () => setState(
                                              () => _follow[name] = false,
                                            ),
                                            style: OutlinedButton.styleFrom(
                                              padding: EdgeInsets.zero,
                                              minimumSize: const Size(96, 36),
                                            ),
                                            child: Text(action),
                                          )
                                        : GradientActionButton(
                                            label: action,
                                            compact: true,
                                            onPressed: () => setState(
                                              () => _follow[name] = true,
                                            ),
                                          ),
                                  ),
                                ],
                              ),
                            ),
                            if (name != _people.last.$2)
                              const Divider(height: 1),
                          ],
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
                if (showPhotos) ...[
                  const Text(
                    'Photos',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: _photos
                        .map(
                          (asset) => Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(right: 4),
                              child: AspectRatio(
                                aspectRatio: 1,
                                child: SocialImage(
                                  '$folder/$asset',
                                  borderRadius: 10,
                                ),
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ],
                if (_filter == 3)
                  const Text(
                    'No matching tags yet.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.onSurfaceVariant),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
