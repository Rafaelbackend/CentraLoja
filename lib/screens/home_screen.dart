import 'package:cached_network_image/cached_network_image.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../data/database.dart';
import '../models/catalog.dart';
import '../models/store.dart';
import '../services/catalog_service.dart';
import '../theme/app_theme.dart';
import '../widgets/smart_image.dart';
import 'auth/login_screen.dart';
import 'catalog_view_screen.dart';
import 'owner/owner_dashboard_screen.dart';
import 'store_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Map<String, List<Store>> _buildCategories() {
    final map = <String, List<Store>>{};
    for (final store in appDatabase) {
      map.putIfAbsent(store.category, () => []).add(store);
    }
    return map;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.dark,
      body: _body(context),
    ); // Scaffold
  }

  Widget _body(BuildContext context) {
    final categories = _buildCategories();
    return CustomScrollView(
      slivers: <Widget>[
        SliverAppBar(
          pinned: true,
          floating: false,
          backgroundColor: const Color(0xF20A192F),
          surfaceTintColor: Colors.transparent,
          automaticallyImplyLeading: false,
          title: const _LogoTitle(),
          bottom: const _AppBarDivider(),
          actions: <Widget>[
            StreamBuilder<User?>(
              stream: FirebaseAuth.instance.authStateChanges(),
              builder: (context, snap) {
                if (snap.data != null) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: IconButton(
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const OwnerDashboardScreen()),
                      ),
                      icon: const Icon(Icons.store_rounded,
                          color: AppColors.lime),
                      tooltip: 'Minha área',
                    ),
                  ); // Padding
                }
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: TextButton(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const LoginScreen()),
                    ),
                    child: const Text(
                      'Sou Lojista',
                      style: TextStyle(
                          color: AppColors.lime,
                          fontWeight: FontWeight.w700,
                          fontSize: 13),
                    ),
                  ),
                ); // Padding
              },
            ),
          ], // actions <Widget>[]
        ),
        SliverToBoxAdapter(
          child: _FeaturedBanner(store: appDatabase.first),
        ),
        //Catálogos de lojistas (Firestore)
        SliverToBoxAdapter(
          child: StreamBuilder<List<Catalog>>(
            stream: CatalogService.activeCatalogs(),
            builder: (context, snapshot) {
              final catalogs = snapshot.data ?? [];
              if (catalogs.isEmpty) return const SizedBox.shrink();
              return _CatalogRow(
                  title: 'Catálogos de Lojistas', catalogs: catalogs);
            },
          ),
        ),
        //Lojas de exemplo
        SliverToBoxAdapter(
          child: _CategoryRow(
              title: 'Mais Acessados', stores: appDatabase),
        ),
        for (final entry in categories.entries)
          SliverToBoxAdapter(
            child: _CategoryRow(title: entry.key, stores: entry.value),
          ),
        const SliverToBoxAdapter(child: SizedBox(height: 40)),
      ], // slivers <Widget>[]
    ); // CustomScrollView
  }
}

// ── AppBar widgets ────────────────────────────────────────────────────────────

class _LogoTitle extends StatelessWidget {
  const _LogoTitle();

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: <Widget>[
        Text('Centra',
            style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w900,
                color: AppColors.textPrimary,
                letterSpacing: -0.5)),
        Text('Loja',
            style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w900,
                color: AppColors.lime,
                letterSpacing: -0.5)),
      ], // <Widget>[]
    ); // Row
  }
}

class _AppBarDivider extends StatelessWidget implements PreferredSizeWidget {
  const _AppBarDivider();

  @override
  Size get preferredSize => const Size.fromHeight(1);

  @override
  Widget build(BuildContext context) =>
      Container(height: 1, color: AppColors.darkBorder);
}

// ── Featured Banner ───────────────────────────────────────────────────────────

class _FeaturedBanner extends StatelessWidget {
  final Store store;
  const _FeaturedBanner({required this.store});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => StoreScreen(store: store)),
      ),
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.52,
        child: Stack(
          fit: StackFit.expand,
          children: <Widget>[
            CachedNetworkImage(
              imageUrl: store.bannerUrl ?? store.logoUrl ?? '',
              fit: BoxFit.cover,
              placeholder: (_, __) => Container(color: AppColors.darkCard),
              errorWidget: (_, __, ___) =>
                  Container(color: AppColors.darkCard),
            ),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: <Color>[
                    Colors.transparent,
                    Color(0x880A192F),
                    AppColors.dark,
                  ],
                  stops: [0.2, 0.55, 1.0],
                ),
              ),
            ),
            Positioned(
              left: 20,
              right: 20,
              bottom: 28,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.purpleSoft,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Text('DESTAQUE',
                        style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                            letterSpacing: 1.5)),
                  ),
                  const SizedBox(height: 8),
                  Text(store.name,
                      style: const TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w900,
                          color: AppColors.textPrimary,
                          shadows: [
                            Shadow(color: Colors.black54, blurRadius: 10)
                          ])),
                  const SizedBox(height: 6),
                  Row(
                    children: <Widget>[
                      const Icon(Icons.star_rounded,
                          color: AppColors.lime, size: 15),
                      const SizedBox(width: 4),
                      Text(store.rating.toStringAsFixed(1),
                          style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: AppColors.lime)),
                      const SizedBox(width: 10),
                      Text(store.category,
                          style: const TextStyle(
                              fontSize: 13,
                              color: AppColors.textSecondary)),
                    ], // <Widget>[]
                  ), // Row
                  const SizedBox(height: 18),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 10),
                    decoration: BoxDecoration(
                      color: AppColors.lime,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Icon(Icons.storefront_rounded,
                            size: 16, color: AppColors.dark),
                        SizedBox(width: 8),
                        Text('Ver Catálogo',
                            style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                                color: AppColors.dark)),
                      ], // <Widget>[]
                    ), // Row
                  ), // Container
                ], // <Widget>[]
              ), // Column
            ),
          ], // <Widget>[]
        ), // Stack
      ), // SizedBox
    ); // GestureDetector
  }
}

// ── Firestore catalog row ─────────────────────────────────────────────────────

class _CatalogRow extends StatelessWidget {
  final String title;
  final List<Catalog> catalogs;
  const _CatalogRow({required this.title, required this.catalogs});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
          child: Row(
            children: <Widget>[
              Text(title,
                  style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textPrimary)),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.purpleSoft.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text('NOVO',
                    style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        color: AppColors.purpleSoft,
                        letterSpacing: 1)),
              ),
            ], // <Widget>[]
          ), // Row
        ),
        SizedBox(
          height: 210,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: catalogs.length,
            itemBuilder: (_, i) => _CatalogCard(catalog: catalogs[i]),
          ), // ListView.builder
        ),
      ], // <Widget>[]
    ); // Column
  }
}

class _CatalogCard extends StatelessWidget {
  final Catalog catalog;
  const _CatalogCard({required this.catalog});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
            builder: (_) => CatalogViewScreen(catalog: catalog)),
      ),
      child: Container(
        width: 148,
        margin: const EdgeInsets.only(right: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Stack(
                children: <Widget>[
                  SizedBox(
                    width: 148,
                    height: 148,
                    child: SmartImage(
                      url: catalog.bannerUrl ?? catalog.logoUrl,
                      fallback: Container(
                        color: AppColors.darkCard,
                        alignment: Alignment.center,
                        child: Text(catalog.name[0],
                            style: const TextStyle(
                                fontSize: 40,
                                fontWeight: FontWeight.w900,
                                color: AppColors.textSecondary)),
                      ),
                    ),
                  ),
                  if (catalog.logoUrl != null)
                    Positioned(
                      bottom: 7,
                      left: 7,
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                              color: AppColors.darkBorder, width: 2),
                          color: AppColors.darkCard,
                        ),
                        child: ClipOval(
                          child: SmartImage(
                            url: catalog.logoUrl,
                            fallback: const SizedBox.shrink(),
                          ),
                        ),
                      ),
                    ),
                ], // <Widget>[]
              ), // Stack
            ),
            const SizedBox(height: 8),
            Text(catalog.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary)),
            const SizedBox(height: 2),
            Row(
              children: <Widget>[
                const Icon(Icons.star_rounded,
                    size: 12, color: AppColors.lime),
                const SizedBox(width: 3),
                Text(catalog.rating.toStringAsFixed(1),
                    style: const TextStyle(
                        fontSize: 11,
                        color: AppColors.lime,
                        fontWeight: FontWeight.w600)),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(catalog.category,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontSize: 11,
                          color: AppColors.textSecondary)),
                ),
              ], // <Widget>[]
            ), // Row
          ], // <Widget>[]
        ), // Column
      ), // Container
    ); // GestureDetector
  }
}

// ── Hardcoded store rows ──────────────────────────────────────────────────────

class _CategoryRow extends StatelessWidget {
  final String title;
  final List<Store> stores;
  const _CategoryRow({required this.title, required this.stores});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
          child: Text(title,
              style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary)),
        ),
        SizedBox(
          height: 210,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: stores.length,
            itemBuilder: (_, i) => _StoreCard(store: stores[i]),
          ), // ListView.builder
        ),
      ], // <Widget>[]
    ); // Column
  }
}

class _StoreCard extends StatelessWidget {
  final Store store;
  const _StoreCard({required this.store});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => StoreScreen(store: store)),
      ),
      child: Container(
        width: 148,
        margin: const EdgeInsets.only(right: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Stack(
                children: <Widget>[
                  SizedBox(
                    width: 148,
                    height: 148,
                    child: CachedNetworkImage(
                      imageUrl: store.bannerUrl ?? store.logoUrl ?? '',
                      fit: BoxFit.cover,
                      placeholder: (_, __) =>
                          Container(color: AppColors.darkCard),
                      errorWidget: (_, __, ___) => Container(
                        color: AppColors.darkCard,
                        alignment: Alignment.center,
                        child: Text(store.name[0],
                            style: const TextStyle(
                                fontSize: 40,
                                fontWeight: FontWeight.w900,
                                color: AppColors.textSecondary)),
                      ),
                    ),
                  ),
                  if (store.logoUrl != null)
                    Positioned(
                      bottom: 7,
                      left: 7,
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                              color: AppColors.darkBorder, width: 2),
                          color: AppColors.darkCard,
                        ),
                        child: ClipOval(
                          child: CachedNetworkImage(
                            imageUrl: store.logoUrl!,
                            fit: BoxFit.cover,
                            placeholder: (_, __) =>
                                const SizedBox.shrink(),
                            errorWidget: (_, __, ___) =>
                                const SizedBox.shrink(),
                          ),
                        ),
                      ),
                    ),
                ], // <Widget>[]
              ), // Stack
            ),
            const SizedBox(height: 8),
            Text(store.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary)),
            const SizedBox(height: 2),
            Row(
              children: <Widget>[
                const Icon(Icons.star_rounded,
                    size: 12, color: AppColors.lime),
                const SizedBox(width: 3),
                Text(store.rating.toStringAsFixed(1),
                    style: const TextStyle(
                        fontSize: 11,
                        color: AppColors.lime,
                        fontWeight: FontWeight.w600)),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(store.category,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontSize: 11,
                          color: AppColors.textSecondary)),
                ),
              ], // <Widget>[]
            ), // Row
          ], // <Widget>[]
        ), // Column
      ), // Container
    ); // GestureDetector
  }
}
