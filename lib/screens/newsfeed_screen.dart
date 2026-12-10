import 'package:material_ui/material_ui.dart';

import '../constants.dart';
import '../widgets/post_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const _StatusBar(),
        const _NewsfeedHeader(),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.only(bottom: 16),
            children: const [
              SizedBox(height: 8),
              PostCard(
                author: 'Honey Alcantara',
                postedAt: '5 hours ago',
                text: 'I can do this all day! #avengersassemble',
                avatarSource: 'assets/images/honey_alcantara.png',
                likeCount: 42,
                commentLabel: 'Write a comment',
                initiallyLiked: true,
              ),
              SizedBox(height: 8),
              PostCard(
                author: profileName,
                postedAt: 'Yesterday at 2:42 PM',
                text: 'iron man☠️☠️☠️',
                avatarSource: profileAvatarSource,
                likeCount: 177,
                commentLabel: 'Comments',
                imageSource: 'assets/images/iron_man.png',
                initiallyLiked: true,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _StatusBar extends StatelessWidget {
  const _StatusBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 24,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      color: Colors.white,
      child: Row(
        children: [
          const Text(
            '9:29',
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
          ),
          const Spacer(),
          const Icon(Icons.signal_cellular_4_bar, size: 14),
          const SizedBox(width: 4),
          const Icon(Icons.wifi, size: 14),
          const SizedBox(width: 4),
          Container(
            width: 21,
            height: 10,
            padding: const EdgeInsets.all(1),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black, width: 1),
              borderRadius: BorderRadius.circular(2),
            ),
            child: Align(
              alignment: Alignment.centerRight,
              child: Container(width: 13, color: Colors.black),
            ),
          ),
        ],
      ),
    );
  }
}

class _NewsfeedHeader extends StatelessWidget {
  const _NewsfeedHeader();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 54,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      color: Colors.white,
      child: Row(
        children: [
          const Text(
            'pesbook',
            style: TextStyle(
              color: fbPrimary,
              fontSize: 27,
              fontWeight: FontWeight.w800,
              letterSpacing: -1,
            ),
          ),
          const Spacer(),
          _CircleAction(icon: Icons.add),
          const SizedBox(width: 8),
          _CircleAction(icon: Icons.search),
          const SizedBox(width: 8),
          _CircleAction(icon: Icons.menu),
        ],
      ),
    );
  }
}

class _CircleAction extends StatelessWidget {
  const _CircleAction({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 38,
      height: 38,
      decoration: const BoxDecoration(
        color: Color(0xFFF0F2F5),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: fbSecondary, size: 21),
    );
  }
}
