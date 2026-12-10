import 'package:material_ui/material_ui.dart';

import '../constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text.dart';
import '../widgets/image_with_fallback.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _following = false;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          Container(
            height: 48,
            width: double.infinity,
            alignment: Alignment.centerLeft,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            color: const Color(0xFFF7F5FB),
            child: const CustomText(
              profileName,
              style: TextStyle(
                color: fbPrimary,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          Expanded(
            child: Column(
              children: [
                SizedBox(
                  height: 175,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Positioned.fill(
                        child: AppImage(
                          source: profileCoverSource,
                          fallback: const _CoverFallback(),
                        ),
                      ),
                      Positioned(
                        left: 16,
                        bottom: -34,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: const AppAvatar(
                            source: profileAvatarSource,
                            size: 84,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 38),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const CustomText(
                        profileName,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${_formatCount(profileFollowerCount)} followers · '
                        '$profileFollowingCount following',
                        style: const TextStyle(
                          color: Color(0xFF77737E),
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: CustomButton(
                              label: _following ? 'Following' : 'Follow',
                              icon: _following
                                  ? Icons.check
                                  : Icons.person_add_alt_1,
                              onPressed: () =>
                                  setState(() => _following = !_following),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: CustomButton(
                              label: 'Message',
                              icon: Icons.chat_bubble_outline,
                              outlined: true,
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'Messaging is not available yet.',
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                const TabBar(
                  labelColor: fbPrimary,
                  unselectedLabelColor: Color(0xFF66636D),
                  indicatorColor: fbPrimary,
                  tabs: [
                    Tab(text: 'Posts'),
                    Tab(text: 'About'),
                    Tab(text: 'Photos'),
                  ],
                ),
                Expanded(
                  child: TabBarView(
                    children: [
                      _ProfilePosts(),
                      const _AboutTab(),
                      const _PhotosTab(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatCount(int count) {
    if (count >= 1000000) {
      final millions = count / 1000000;
      return '${millions.toStringAsFixed(millions % 1 == 0 ? 0 : 1)}M';
    }
    if (count >= 1000) {
      final thousands = count / 1000;
      return '${thousands.toStringAsFixed(thousands % 1 == 0 ? 0 : 1)}K';
    }
    return count.toString();
  }
}

class _ProfilePosts extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.only(top: 8, bottom: 16),
      children: const [
        PostCard(
          author: profileName,
          postedAt: 'Just now',
          text: 'Welcome to my profile!',
          avatarSource: profileAvatarSource,
          likeCount: 0,
          commentLabel: 'Write a comment',
          initiallyLiked: false,
          imageSource: 'assets/images/iron_man.png',
        ),
      ],
    );
  }
}

class _AboutTab extends StatelessWidget {
  const _AboutTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const CustomText(
          'About',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 12),
        _AboutRow(icon: Icons.school_outlined, text: 'Studies $profileCourse'),
        const _AboutRow(
          icon: Icons.location_on_outlined,
          text: 'Lives in the Philippines',
        ),
        const _AboutRow(
          icon: Icons.favorite_border,
          text: 'Enjoys technology and creative projects',
        ),
      ],
    );
  }
}

class _AboutRow extends StatelessWidget {
  const _AboutRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Icon(icon, color: fbSecondary),
          const SizedBox(width: 12),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}

class _PhotosTab extends StatelessWidget {
  const _PhotosTab();

  static const _photos = [
    profileAvatarSource,
    profileCoverSource,
    'assets/images/honey_alcantara.png',
    'assets/images/huss_huss_huss.png',
    'assets/images/deio.png',
    'assets/images/khloe.png',
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(2),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 2,
        mainAxisSpacing: 2,
      ),
      itemCount: _photos.length,
      itemBuilder: (context, index) =>
          AppImage(source: _photos[index], fallback: const _CoverFallback()),
    );
  }
}

class _CoverFallback extends StatelessWidget {
  const _CoverFallback();

  @override
  Widget build(BuildContext context) {
    return const DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF5A9B8B), Color(0xFF174E56)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Center(
        child: Icon(Icons.landscape, color: Colors.white70, size: 48),
      ),
    );
  }
}
