import 'package:material_ui/material_ui.dart';

import '../constants.dart';
import '../widgets/comment_section.dart';
import '../widgets/image_with_fallback.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({
    super.key,
    required this.author,
    required this.postedAt,
    required this.text,
    required this.avatarSource,
    required this.initialLikeCount,
    this.imageSource,
  });

  final String author;
  final String postedAt;
  final String text;
  final String? avatarSource;
  final int initialLikeCount;
  final String? imageSource;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int _likeCount = widget.initialLikeCount;
  bool _liked = false;
  final _commentFocusNode = FocusNode();

  @override
  void dispose() {
    _commentFocusNode.dispose();
    super.dispose();
  }

  void _toggleLike() {
    setState(() {
      _liked = !_liked;
      _likeCount += _liked ? 1 : -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: fbDark,
        elevation: 0,
        centerTitle: true,
        title: Text(
          widget.author,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: fbPrimary,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          if (widget.imageSource != null)
            AspectRatio(
              aspectRatio: 4 / 3,
              child: AppImage(
                source: widget.imageSource,
                fallback: Container(
                  color: const Color(0xFFE7E9ED),
                  alignment: Alignment.center,
                  child: const Icon(
                    Icons.image_not_supported_outlined,
                    color: Color(0xFF65676B),
                    size: 40,
                  ),
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 12, 10),
            child: Row(
              children: [
                AppAvatar(source: widget.avatarSource, size: 40),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.author,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        widget.postedAt,
                        style: const TextStyle(
                          color: Color(0xFF65676B),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.more_horiz, color: Color(0xFF65676B)),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
            child: Text(widget.text, style: const TextStyle(fontSize: 16)),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            child: Row(
              children: [
                Icon(Icons.thumb_up, size: 16, color: fbPrimary),
                const SizedBox(width: 6),
                Text('$_likeCount'),
                const Spacer(),
                const Text(
                  'Comments',
                  style: TextStyle(color: Color(0xFF65676B), fontSize: 13),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          SizedBox(
            height: 48,
            child: Row(
              children: [
                Expanded(
                  child: _DetailAction(
                    icon: _liked ? Icons.thumb_up : Icons.thumb_up_alt_outlined,
                    label: 'Like',
                    selected: _liked,
                    onTap: _toggleLike,
                  ),
                ),
                Expanded(
                  child: _DetailAction(
                    icon: Icons.chat_bubble_outline,
                    label: 'Comment',
                    onTap: _commentFocusNode.requestFocus,
                  ),
                ),
                const Expanded(
                  child: _DetailAction(
                    icon: Icons.share_outlined,
                    label: 'Share',
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          CommentSection(focusNode: _commentFocusNode),
        ],
      ),
    );
  }
}

class _DetailAction extends StatelessWidget {
  const _DetailAction({
    required this.icon,
    required this.label,
    this.selected = false,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? fbPrimary : const Color(0xFF65676B);
    return InkWell(
      onTap: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 19, color: color),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 13,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
