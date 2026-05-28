import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class SmartImage extends StatelessWidget {
  final String? url;
  final BoxFit fit;
  final double? width;
  final double? height;
  final Widget? fallback;

  const SmartImage({
    super.key,
    required this.url,
    this.fit = BoxFit.cover,
    this.width,
    this.height,
    this.fallback,
  });

  bool get _isLocal =>
      url != null && !url!.startsWith('http') && !url!.startsWith('https');

  @override
  Widget build(BuildContext context) {
    final placeholder = fallback ?? Container(color: AppColors.darkCard);
    if (url == null || url!.isEmpty) return placeholder;

    if (_isLocal) {
      return Image.file(
        File(url!),
        fit: fit,
        width: width,
        height: height,
        errorBuilder: (_, __, ___) => placeholder,
      ); // Image.file
    }

    return CachedNetworkImage(
      imageUrl: url!,
      fit: fit,
      width: width,
      height: height,
      placeholder: (_, __) => placeholder,
      errorWidget: (_, __, ___) => placeholder,
    ); // CachedNetworkImage
  }
}
