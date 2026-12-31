import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/social_components.dart';

class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key});

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  final _caption = TextEditingController();
  final _location = TextEditingController();
  final _tags = TextEditingController();
  final _altText = TextEditingController();
  bool _selectedPhoto = false;
  bool _accessibilityExpanded = true;

  @override
  void dispose() {
    _caption.dispose();
    _location.dispose();
    _tags.dispose();
    _altText.dispose();
    super.dispose();
  }

  void _share() {
    if (!_selectedPhoto) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Choose a photo or video before sharing.'),
        ),
      );
      return;
    }
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Your post was shared.')));
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.close),
        ),
        title: const Text(
          'New post',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: GradientActionButton(
              label: 'Share',
              compact: true,
              onPressed: _share,
            ),
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  InkWell(
                    onTap: () => setState(() => _selectedPhoto = true),
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      height: 220,
                      decoration: BoxDecoration(
                        color: const Color(0xFFFAF8FC),
                        border: Border.all(
                          color: AppColors.surfaceVariant,
                          width: 2,
                          style: BorderStyle.solid,
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: _selectedPhoto
                          ? ClipRRect(
                              borderRadius: BorderRadius.circular(18),
                              child: SocialImage(
                                'assets/reference/create_post_modal_mobile/image_1.png',
                                fit: BoxFit.cover,
                              ),
                            )
                          : Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  width: 56,
                                  height: 56,
                                  decoration: const BoxDecoration(
                                    color: Color(0xFFEDE7F6),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.add_photo_alternate_outlined,
                                    color: AppColors.primary,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                const Text(
                                  'Select photos or video',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                const Text(
                                  'Supports JPG, PNG, MP4 up to 100 MB',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.onSurfaceVariant,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                GradientActionButton(
                                  label: 'Choose from Gallery',
                                  compact: true,
                                  onPressed: () =>
                                      setState(() => _selectedPhoto = true),
                                ),
                              ],
                            ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Row(
                    children: [
                      SocialImage(
                        'assets/reference/create_post_modal_mobile/image_1.png',
                        width: 36,
                        height: 36,
                        circular: true,
                      ),
                      SizedBox(width: 8),
                      Text(
                        'maya.lin',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _caption,
                    maxLines: 4,
                    maxLength: 2200,
                    decoration: const InputDecoration(
                      hintText: 'Write a caption...',
                      alignLabelWithHint: true,
                      filled: true,
                      fillColor: Color(0xFFFAF8FC),
                    ),
                  ),
                  const SizedBox(height: 8),
                  _TextEntryRow(
                    controller: _location,
                    hint: 'Add location',
                    icon: Icons.location_on_outlined,
                  ),
                  const Divider(height: 1),
                  _TextEntryRow(
                    controller: _tags,
                    hint: 'Tag people',
                    icon: Icons.person_add_alt_1_outlined,
                  ),
                  const Divider(height: 1),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text(
                      'Accessibility',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    trailing: Icon(
                      _accessibilityExpanded
                          ? Icons.keyboard_arrow_up
                          : Icons.keyboard_arrow_down,
                    ),
                    onTap: () => setState(
                      () => _accessibilityExpanded = !_accessibilityExpanded,
                    ),
                  ),
                  if (_accessibilityExpanded)
                    TextField(
                      controller: _altText,
                      decoration: const InputDecoration(
                        hintText: 'Write alt text for screen readers...',
                      ),
                    ),
                  const SizedBox(height: 8),
                  const Divider(height: 1),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: SizedBox(
                width: double.infinity,
                child: GradientActionButton(
                  label: 'Share Post',
                  onPressed: _share,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TextEntryRow extends StatelessWidget {
  const _TextEntryRow({
    required this.controller,
    required this.hint,
    required this.icon,
  });

  final TextEditingController controller;
  final String hint;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: controller,
            decoration: InputDecoration(
              hintText: hint,
              border: InputBorder.none,
              filled: false,
            ),
          ),
        ),
        Icon(icon, color: AppColors.onSurfaceVariant),
      ],
    );
  }
}
