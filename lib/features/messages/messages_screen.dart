import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/social_components.dart';

class MessagesScreen extends StatefulWidget {
  const MessagesScreen({super.key});

  @override
  State<MessagesScreen> createState() => _MessagesScreenState();
}

class _MessagesScreenState extends State<MessagesScreen> {
  final _search = TextEditingController();
  final _message = TextEditingController();
  int _selected = 0;
  final List<_Conversation> _conversations = [
    _Conversation(
      'image_1.png',
      'elena.studio',
      'Send you the Kyoto presets!',
      '2m',
      'Hey Maya! Just saw your Kyoto lanterns post — the color grading is gorgeous.',
      online: true,
    ),
    _Conversation(
      'image_2.png',
      'lucas.chen',
      'Are we still shooting at 5?',
      '18m',
      'Are we still shooting at 5?',
      unread: 2,
      online: true,
    ),
    _Conversation(
      'image_3.png',
      'noah.frames',
      'Loved the studio shots!',
      '1h',
      'Loved the studio shots!',
      unread: 1,
    ),
    _Conversation(
      'image_4.png',
      'sora.k',
      'Thanks for sharing that link',
      '1d',
      'Thanks for sharing that link',
    ),
  ];

  static const _folder = 'assets/reference/messages_mobile';

  @override
  void dispose() {
    _search.dispose();
    _message.dispose();
    super.dispose();
  }

  void _send() {
    final text = _message.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _conversations[_selected].reply = text;
      _message.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final visible = _conversations
        .asMap()
        .entries
        .where(
          (entry) => entry.value.username.toLowerCase().contains(
            _search.text.toLowerCase(),
          ),
        )
        .toList();
    final conversation = _conversations[_selected];

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.of(context).maybePop(),
          icon: const Icon(Icons.arrow_back),
        ),
        title: const Text(
          'Messages',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        ),
        actions: [
          IconButton(
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Choose a person to start a chat.')),
            ),
            icon: const Icon(Icons.edit_square),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SearchField(
            controller: _search,
            hint: 'Search conversations...',
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 16),
          SocialCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: visible.asMap().entries.map((visibleEntry) {
                final item = visibleEntry.value.value;
                final originalIndex = visibleEntry.value.key;
                return Column(
                  children: [
                    InkWell(
                      onTap: () => setState(() => _selected = originalIndex),
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Row(
                          children: [
                            Stack(
                              clipBehavior: Clip.none,
                              children: [
                                SocialImage(
                                  '$_folder/${item.avatar}',
                                  width: 48,
                                  height: 48,
                                  circular: true,
                                ),
                                if (item.online)
                                  const Positioned(
                                    right: -1,
                                    bottom: -1,
                                    child: CircleAvatar(
                                      radius: 7,
                                      backgroundColor: Colors.white,
                                      child: CircleAvatar(
                                        radius: 5,
                                        backgroundColor: AppColors.success,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.username,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Text(
                                    item.preview,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: item.unread > 0
                                          ? FontWeight.w600
                                          : FontWeight.normal,
                                      color: AppColors.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  item.time,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: AppColors.onSurfaceVariant,
                                  ),
                                ),
                                if (item.unread > 0)
                                  CircleAvatar(
                                    radius: 10,
                                    backgroundColor: AppColors.primary,
                                    child: Text(
                                      '${item.unread}',
                                      style: const TextStyle(
                                        fontSize: 11,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (visibleEntry.key < visible.length - 1)
                      const Divider(height: 1),
                  ],
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFFAF8FC),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.outlineVariant),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    SocialImage(
                      '$_folder/${conversation.avatar}',
                      width: 34,
                      height: 34,
                      circular: true,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            conversation.username,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            conversation.online
                                ? '● Active now'
                                : 'Active recently',
                            style: const TextStyle(
                              fontSize: 11,
                              color: AppColors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.call_outlined, size: 18),
                    const SizedBox(width: 8),
                    const Icon(Icons.videocam_outlined, size: 18),
                  ],
                ),
                const Divider(height: 20),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    constraints: const BoxConstraints(maxWidth: 270),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppColors.outlineVariant),
                    ),
                    child: Text(conversation.message),
                  ),
                ),
                if (conversation.reply.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Container(
                      constraints: const BoxConstraints(maxWidth: 270),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [AppColors.primary, AppColors.secondary],
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        conversation.reply,
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _message,
                        decoration: InputDecoration(
                          hintText: 'Message ${conversation.username}...',
                          isDense: true,
                        ),
                        onSubmitted: (_) => _send(),
                      ),
                    ),
                    const SizedBox(width: 6),
                    GradientActionButton(
                      label: 'Send',
                      compact: true,
                      onPressed: _send,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Conversation {
  _Conversation(
    this.avatar,
    this.username,
    this.preview,
    this.time,
    this.message, {
    this.unread = 0,
    this.online = false,
  });

  final String avatar;
  final String username;
  final String preview;
  final String time;
  final String message;
  final int unread;
  final bool online;
  String reply = '';
}
