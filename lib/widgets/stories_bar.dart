import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../models/store.dart';
import '../theme/app_theme.dart';

class StoriesBar extends StatelessWidget {
  final List<Store> stores;
  final Store activeStore;
  final ValueChanged<Store> onStoreSelected;

  const StoriesBar({
    super.key,
    required this.stores,
    required this.activeStore,
    required this.onStoreSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.darkCard,
        border: Border(
          bottom: BorderSide(color: AppColors.darkBorder),
        ),
      ),
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: SizedBox(
        height: 92,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: stores.length,
          separatorBuilder: (_, __) => const SizedBox(width: 16),
          itemBuilder: (context, index) {
            final store = stores[index];
            final isActive = store.slug == activeStore.slug;
            return _StoryItem(
              store: store,
              isActive: isActive,
              onTap: () => onStoreSelected(store),
            );
          },
        ),
      ),
    );
  }
}

class _StoryItem extends StatelessWidget {
  final Store store;
  final bool isActive;
  final VoidCallback onTap;

  const _StoryItem({
    required this.store,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final firstName = store.name.split(' ').first;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Avatar com borda animada
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: isActive ? AppColors.lime : AppColors.darkBorder,
                width: 3,
              ),
              boxShadow: isActive
                  ? [
                      BoxShadow(
                        color: AppColors.lime.withOpacity(0.25),
                        blurRadius: 8,
                        spreadRadius: 2,
                      )
                    ]
                  : [],
            ),
            child: ClipOval(
              child: store.logoUrl != null
                  ? CachedNetworkImage(
                      imageUrl: store.logoUrl!,
                      fit: BoxFit.cover,
                      placeholder: (_, __) => _avatarFallback(store.name),
                      errorWidget: (_, __, ___) => _avatarFallback(store.name),
                    )
                  : _avatarFallback(store.name),
            ),
          ),
          const SizedBox(height: 6),
          // Nome (primeira palavra)
          SizedBox(
            width: 68,
            child: Text(
              firstName,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11,
                color: isActive ? AppColors.lime : AppColors.textSecondary,
                fontWeight:
                    isActive ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _avatarFallback(String name) {
    return Container(
      color: AppColors.dark,
      alignment: Alignment.center,
      child: Text(
        name[0].toUpperCase(),
        style: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w900,
          color: AppColors.textPrimary,
        ),
      ),
    );
  }
}
