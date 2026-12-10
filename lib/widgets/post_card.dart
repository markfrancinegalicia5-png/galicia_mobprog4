import 'package:material_ui/material_ui.dart';

import '../constants.dart';
import '../screens/detail_screen.dart';
import 'comment_section.dart';
import 'image_with_fallback.dart';

class PostCard extends StatefulWidget {
  const PostCard({
    super.key,
    required this.author,
    required this.postedAt,
    required this.text,
    required this.avatarSource,
    required this.likeCount,
    required this.commentLabel,
    this.imageSource,
    this.initiallyLiked = false,
    this.onTap,
  });

  final String author;
  final String postedAt;
  final String text;
  final String? avatarSource;
  final int likeCount;
  final String commentLabel;
  final String? imageSource;
  final bool initiallyLiked;
  final VoidCallback? onTap;

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  late bool _liked = widget.initiallyLiked;
  final _commentFocusNode = FocusNode();

  @override
  void dispose() {
    _commentFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final displayedLikeCount =
        widget.likeCount +
        (_liked == widget.initiallyLiked
            ? 0
            : _liked
            ? 1
            : -1);

    return Material(
      color: Colors.white,
      child: InkWell(
        onTap:
            widget.onTap ??
            () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (context) => DetailScreen(
                    author: widget.author,
                    postedAt: widget.postedAt,
                    text: widget.text,
                    avatarSource: widget.avatarSource,
                    imageSource: widget.imageSource,
                    initialLikeCount: displayedLikeCount,
                  ),
                ),
              );
            },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 10, 6),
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
                        Row(
                          children: [
                            Text(
                              widget.postedAt,
                              style: const TextStyle(
                                color: Color(0xFF65676B),
                                fontSize: 12,
                              ),
                            ),
                            const SizedBox(width: 3),
                            const Icon(
                              Icons.public,
                              size: 12,
                              color: Color(0xFF65676B),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.more_horiz, color: Color(0xFF65676B)),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 4, 12, 10),
              child: Text(widget.text, style: const TextStyle(fontSize: 14)),
            ),
            if (widget.imageSource != null)
              AspectRatio(
                aspectRatio: 16 / 10,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(2),
                    child: AppImage(
                      source: widget.imageSource,
                      fallback: Container(
                        color: const Color(0xFFE7E9ED),
                        alignment: Alignment.center,
                        child: const Icon(
                          Icons.image_not_supported_outlined,
                          color: Color(0xFF65676B),
                          size: 34,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            SizedBox(
              height: 42,
              child: Row(
                children: [
                  Expanded(
                    child: _PostAction(
                      icon: _liked
                          ? Icons.thumb_up
                          : Icons.thumb_up_alt_outlined,
                      label: '$displayedLikeCount',
                      active: _liked,
                      onTap: () => setState(() => _liked = !_liked),
                    ),
                  ),
                  Expanded(
                    child: _PostAction(
                      icon: Icons.chat_bubble_outline,
                      label: 'Comment',
                      onTap: _commentFocusNode.requestFocus,
                    ),
                  ),
                  const Expanded(
                    child: _PostAction(
                      icon: Icons.share_outlined,
                      label: 'Share',
                    ),
                  ),
                ],
              ),
            ),
            CommentSection(
              hintText: widget.commentLabel,
              focusNode: _commentFocusNode,
            ),
          ],
        ),
      ),
    );
  }
}

class _PostAction extends StatelessWidget {
  const _PostAction({
    required this.icon,
    required this.label,
    this.active = false,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final color = active ? fbPrimary : const Color(0xFF65676B);
    return InkWell(
      onTap: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 20, color: color),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              label,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: color,
                fontSize: 13,
                fontWeight: active ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
