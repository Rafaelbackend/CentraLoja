import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/catalog.dart';
import '../services/catalog_service.dart';
import '../state/cart_state.dart';
import '../theme/app_theme.dart';
import '../widgets/cart_panel.dart';
import '../widgets/smart_image.dart';

class CatalogViewScreen extends StatefulWidget {
  final Catalog catalog;
  const CatalogViewScreen({super.key, required this.catalog});

  @override
  State<CatalogViewScreen> createState() => _CatalogViewScreenState();
}

class _CatalogViewScreenState extends State<CatalogViewScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final TextEditingController _searchCtrl = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CartState>().setCurrentStore(
            name: widget.catalog.name,
            whatsapp: widget.catalog.whatsapp,
          );
    });
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  List<CatalogProduct> _filter(List<CatalogProduct> all) {
    if (_searchQuery.isEmpty) return all;
    return all
        .where((p) =>
            p.name.toLowerCase().contains(_searchQuery) ||
            (p.description ?? '').toLowerCase().contains(_searchQuery))
        .toList();
  }

  Map<String, List<CatalogProduct>> _group(List<CatalogProduct> list) {
    final map = <String, List<CatalogProduct>>{};
    for (final p in list) {
      map.putIfAbsent(p.category, () => []).add(p);
    }
    return map;
  }

  @override
  Widget build(BuildContext context) {
    final cartTotal = context.select<CartState, int>((c) => c.totalItems);

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: AppColors.dark,
      endDrawer: const Drawer(
        backgroundColor: AppColors.darkCard,
        child: CartPanel(),
      ),
      body: _body(),
      floatingActionButton: AnimatedScale(
        scale: cartTotal > 0 ? 1.0 : 0.0,
        duration: const Duration(milliseconds: 200),
        child: FloatingActionButton.extended(
          onPressed: () => _scaffoldKey.currentState?.openEndDrawer(),
          backgroundColor: AppColors.purpleSoft,
          foregroundColor: AppColors.textPrimary,
          elevation: 6,
          icon: const Icon(Icons.shopping_bag_outlined),
          label: Text(
              '$cartTotal ${cartTotal == 1 ? 'item' : 'itens'}',
              style: const TextStyle(fontWeight: FontWeight.w700)),
        ),
      ),
    ); // Scaffold
  }

  Widget _body() {
    final cartTotal = context.select<CartState, int>((c) => c.totalItems);
    final catalog = widget.catalog;

    return StreamBuilder<List<CatalogProduct>>(
      stream: CatalogService.catalogProducts(catalog.id),
      builder: (context, snapshot) {
        final filtered = _filter(snapshot.data ?? []);
        final grouped = _group(filtered);

        return CustomScrollView(
          slivers: <Widget>[
            //Banner AppBar
            SliverAppBar(
              expandedHeight: 240,
              pinned: true,
              backgroundColor: AppColors.darkCard,
              surfaceTintColor: Colors.transparent,
              automaticallyImplyLeading: false,
              title: Text(catalog.name,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w700)),
              leading: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  margin: const EdgeInsets.all(10),
                  decoration: const BoxDecoration(
                      color: Colors.black45, shape: BoxShape.circle),
                  child: const Icon(Icons.arrow_back_ios_new_rounded,
                      color: Colors.white, size: 16),
                ),
              ),
              actions: <Widget>[
                Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: GestureDetector(
                    onTap: () =>
                        _scaffoldKey.currentState?.openEndDrawer(),
                    child: Container(
                      margin: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                          color: Colors.black45,
                          shape: BoxShape.circle),
                      child: Stack(
                        clipBehavior: Clip.none,
                        alignment: Alignment.center,
                        children: <Widget>[
                          const Padding(
                            padding: EdgeInsets.all(8),
                            child: Icon(Icons.shopping_bag_outlined,
                                color: Colors.white, size: 20),
                          ),
                          if (cartTotal > 0)
                            Positioned(
                              top: 2,
                              right: 2,
                              child: Container(
                                width: 15,
                                height: 15,
                                decoration: const BoxDecoration(
                                    color: AppColors.lime,
                                    shape: BoxShape.circle),
                                alignment: Alignment.center,
                                child: Text('$cartTotal',
                                    style: const TextStyle(
                                        fontSize: 8,
                                        fontWeight: FontWeight.w900,
                                        color: AppColors.dark)),
                              ),
                            ),
                        ], // <Widget>[]
                      ), // Stack
                    ),
                  ),
                ),
              ], // actions <Widget>[]
              flexibleSpace: FlexibleSpaceBar(
                collapseMode: CollapseMode.pin,
                background: Stack(
                  fit: StackFit.expand,
                  children: <Widget>[
                    SmartImage(
                      url: catalog.bannerUrl ?? catalog.logoUrl,
                      fallback: Container(color: AppColors.darkCard),
                    ),
                    const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Colors.transparent, AppColors.dark],
                          stops: [0.45, 1.0],
                        ),
                      ),
                    ),
                    if (catalog.logoUrl != null)
                      Positioned(
                        bottom: 16,
                        left: 20,
                        child: Container(
                          width: 68,
                          height: 68,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                                color: AppColors.darkBorder, width: 3),
                            color: AppColors.darkCard,
                          ),
                          child: ClipOval(
                            child: SmartImage(
                              url: catalog.logoUrl,
                              fallback: Center(
                                child: Text(catalog.name[0],
                                    style: const TextStyle(
                                        fontSize: 24,
                                        fontWeight: FontWeight.w900,
                                        color: AppColors.textSecondary)),
                              ),
                            ),
                          ),
                        ),
                      ),
                  ], // <Widget>[]
                ), // Stack
              ),
            ),

            //Info Card
            SliverToBoxAdapter(
              child: Container(
                margin: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.darkCard,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.darkBorder),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(catalog.name,
                                  style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w800,
                                      color: AppColors.textPrimary)),
                              const SizedBox(height: 2),
                              Text(catalog.category,
                                  style: const TextStyle(
                                      fontSize: 13,
                                      color: AppColors.textSecondary)),
                            ], // <Widget>[]
                          ), // Column
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: AppColors.dark,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                                color: AppColors.lime.withOpacity(0.4)),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              const Icon(Icons.star_rounded,
                                  color: AppColors.lime, size: 14),
                              const SizedBox(width: 4),
                              Text(catalog.rating.toStringAsFixed(1),
                                  style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.lime)),
                            ], // <Widget>[]
                          ), // Row
                        ),
                      ], // <Widget>[]
                    ), // Row
                    if (catalog.description.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Container(height: 1, color: AppColors.darkBorder),
                      const SizedBox(height: 12),
                      Text(catalog.description,
                          style: const TextStyle(
                              fontSize: 13,
                              color: AppColors.textSecondary,
                              height: 1.5)),
                    ],
                  ], // <Widget>[]
                ), // Column
              ),
            ),

            //Campo de busca
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 8),
                child: TextField(
                  controller: _searchCtrl,
                  onChanged: (q) => setState(
                      () => _searchQuery = q.trim().toLowerCase()),
                  style: const TextStyle(
                      color: AppColors.textPrimary, fontSize: 14),
                  decoration: InputDecoration(
                    hintText: 'Buscar em ${catalog.name}...',
                    prefixIcon: const Icon(Icons.search_rounded,
                        color: AppColors.textSecondary, size: 20),
                  ),
                ),
              ),
            ),

            //Produtos
            SliverToBoxAdapter(
              child: !snapshot.hasData
                  ? const Padding(
                      padding: EdgeInsets.all(40),
                      child: Center(
                        child: CircularProgressIndicator(
                            color: AppColors.purpleSoft),
                      ),
                    )
                  : grouped.isEmpty
                      ? const Padding(
                          padding: EdgeInsets.all(40),
                          child: Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: <Widget>[
                                Text('🔍',
                                    style: TextStyle(fontSize: 36)),
                                SizedBox(height: 10),
                                Text('Nenhum produto encontrado',
                                    style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.textPrimary)),
                              ], // <Widget>[]
                            ), // Column
                          ),
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            for (final entry in grouped.entries) ...[
                              Padding(
                                padding: const EdgeInsets.fromLTRB(
                                    16, 20, 16, 8),
                                child: Row(
                                  children: <Widget>[
                                    Container(
                                      width: 4,
                                      height: 18,
                                      decoration: BoxDecoration(
                                        color: AppColors.purpleSoft,
                                        borderRadius:
                                            BorderRadius.circular(2),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Text(entry.key,
                                        style: const TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w800,
                                            color: AppColors.textPrimary)),
                                  ], // <Widget>[]
                                ), // Row
                              ),
                              for (final product in entry.value)
                                _ProductRow(product: product),
                            ],
                          ], // <Widget>[]
                        ), // Column
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 100)),
          ], // slivers <Widget>[]
        ); // CustomScrollView
      },
    ); // StreamBuilder
  }
}

class _ProductRow extends StatelessWidget {
  final CatalogProduct product;
  const _ProductRow({required this.product});

  @override
  Widget build(BuildContext context) {
    final qty = context.select<CartState, int>((c) => c.getQty(product.id));

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.darkBorder),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(product.name,
                    style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary)),
                if (product.description != null) ...[
                  const SizedBox(height: 4),
                  Text(product.description!,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                          height: 1.4)),
                ],
                const SizedBox(height: 10),
                if (product.price != null)
                  Text(
                    'R\$ ${product.price!.toStringAsFixed(2).replaceAll('.', ',')}',
                    style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: AppColors.lime),
                  ),
              ], // <Widget>[]
            ), // Column
          ),
          const SizedBox(width: 12),
          Column(
            children: <Widget>[
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: SizedBox(
                  width: 88,
                  height: 88,
                  child: SmartImage(
                    url: product.imageUrl,
                    fallback: Container(color: AppColors.dark),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              _Counter(product: product, qty: qty),
            ], // <Widget>[]
          ), // Column
        ], // <Widget>[]
      ), // Row
    ); // Container
  }
}

class _Counter extends StatelessWidget {
  final CatalogProduct product;
  final int qty;
  const _Counter({required this.product, required this.qty});

  @override
  Widget build(BuildContext context) {
    if (qty == 0) {
      return GestureDetector(
        onTap: () =>
            context.read<CartState>().increment(product.id, product.name),
        child: Container(
          padding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.purpleSoft,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Text('Adicionar',
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: Colors.white)),
        ),
      ); // GestureDetector
    }

    return Container(
      decoration: BoxDecoration(
        color: AppColors.dark,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.purpleSoft),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          GestureDetector(
            onTap: () =>
                context.read<CartState>().decrement(product.id),
            child: const Padding(
              padding: EdgeInsets.all(6),
              child: Icon(Icons.remove_rounded,
                  size: 16, color: AppColors.purpleSoft),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text('$qty',
                style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary)),
          ),
          GestureDetector(
            onTap: () => context
                .read<CartState>()
                .increment(product.id, product.name),
            child: const Padding(
              padding: EdgeInsets.all(6),
              child: Icon(Icons.add_rounded,
                  size: 16, color: AppColors.purpleSoft),
            ),
          ),
        ], // <Widget>[]
      ), // Row
    ); // Container
  }
}
