import 'package:material_ui/material_ui.dart';

import '../constants.dart';
import '../widgets/custom_info.dart';
import 'detail_screen.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  static const _notifications = [
    (
      name: 'huss huss huss',
      post: 'Sprint Update',
      message: 'Liked your post on the newsfeed.',
      avatarSource: 'assets/images/huss_huss_huss.png',
    ),
    (
      name: 'Khloe',
      post: 'UI Mockup',
      message: 'Commented: "Love the new color palette!"',
      avatarSource: 'assets/images/khloe.png',
    ),
    (
      name: 'Ac',
      post: 'Lab 2A Docs',
      message: 'Mentioned you in a comment.',
      avatarSource: 'assets/images/ac.png',
    ),
    (
      name: 'DJ',
      post: 'Flutter Hot Reload',
      message: 'Shared your post to their timeline.',
      avatarSource: 'assets/images/dj.png',
    ),
    (
      name: 'DOGNALYN',
      post: 'Kamusta',
      message: 'Reacted to your recent status update.',
      avatarSource: 'assets/images/dognalyn.png',
    ),
    (
      name: 'DEIO',
      post: 'Recent Update',
      message: 'Mentioned you in a comment.',
      avatarSource: 'assets/images/deio.png',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 42,
          width: double.infinity,
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          color: fbDark,
          child: const Text(
            'Notifications',
            style: TextStyle(
              color: fbTextColorWhite,
              fontSize: 24,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: EdgeInsets.zero,
            itemCount: _notifications.length,
            itemBuilder: (context, index) {
              final notification = _notifications[index];
              return CustomInfo(
                name: notification.name,
                post: notification.post,
                message: notification.message,
                avatarSource: notification.avatarSource,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (context) => DetailScreen(
                        author: notification.name,
                        postedAt: notification.post,
                        text: notification.message,
                        avatarSource: notification.avatarSource,
                        initialLikeCount: 0,
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
