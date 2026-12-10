import 'package:material_ui/material_ui.dart';

import '../constants.dart';

class AppImage extends StatelessWidget {
  const AppImage({
    super.key,
    required this.source,
    this.fit = BoxFit.cover,
    this.fallback,
  });

  final String? source;
  final BoxFit fit;
  final Widget? fallback;

  @override
  Widget build(BuildContext context) {
    final value = source?.trim() ?? '';
    if (value.isEmpty) {
      return _fallback();
    }

    final uri = Uri.tryParse(value);
    final isNetworkImage =
        uri != null && (uri.scheme == 'http' || uri.scheme == 'https');
    if (isNetworkImage) {
      return Image.network(
        value,
        fit: fit,
        errorBuilder: (context, error, stackTrace) => _fallback(),
      );
    }

    return Image.asset(
      value,
      fit: fit,
      errorBuilder: (context, error, stackTrace) => _fallback(),
    );
  }

  Widget _fallback() {
    return fallback ??
        Container(
          color: fbLightPrimary.withValues(alpha: 0.3),
          alignment: Alignment.center,
          child: const Icon(
            Icons.image_not_supported_outlined,
            color: fbSecondary,
          ),
        );
  }
}

class AppAvatar extends StatelessWidget {
  const AppAvatar({
    super.key,
    required this.source,
    this.size = 40,
    this.backgroundColor = fbLightPrimary,
  });

  final String? source;
  final double size;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: SizedBox(
        width: size,
        height: size,
        child: AppImage(
          source: source,
          fallback: Container(
            color: backgroundColor,
            alignment: Alignment.center,
            child: Icon(Icons.person, size: size * 0.62, color: fbSecondary),
          ),
        ),
      ),
    );
  }
}
