import 'package:flutter/material.dart';
import '../../models/catalog.dart';
import '../../services/auth_service.dart';
import '../../services/catalog_service.dart';
import '../../theme/app_theme.dart';
import 'catalog_form_screen.dart';
import 'catalog_products_screen.dart';

class OwnerDashboardScreen extends StatelessWidget {
  const OwnerDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final uid = AuthService.currentUser!.uid;
    final displayName = AuthService.currentUser!.displayName ?? 'Lojista';

    return Scaffold(
      backgroundColor: AppColors.dark,
      appBar: AppBar(
        backgroundColor: const Color(0xF20A192F),
        surfaceTintColor: Colors.transparent,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const Text('Meus Catálogos',
                style:
                    TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
            Text(displayName,
                style: const TextStyle(
                    fontSize: 12, color: AppColors.textSecondary)),
          ], // <Widget>[]
        ), // Column
        actions: <Widget>[
          IconButton(
            onPressed: () async {
              await AuthService.logout();
              if (context.mounted) Navigator.pop(context);
            },
            icon: const Icon(Icons.logout_rounded,
                color: AppColors.textSecondary),
            tooltip: 'Sair',
          ),
        ], // actions <Widget>[]
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const CatalogFormScreen()),
        ),
        backgroundColor: AppColors.purpleSoft,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add_rounded),
        label: const Text('Novo Catálogo',
            style: TextStyle(fontWeight: FontWeight.w700)),
      ),
      body: _body(context, uid),
    ); // Scaffold
  }

  Widget _body(BuildContext context, String uid) {
    return StreamBuilder<List<Catalog>>(
      stream: CatalogService.ownerCatalogs(uid),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.purpleSoft),
          );
        }

        final catalogs = snapshot.data ?? [];

        if (catalogs.isEmpty) {
          return _emptyDashboard(context);
        }

        return ListView.builder(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
          itemCount: catalogs.length,
          itemBuilder: (_, i) => _CatalogCard(catalog: catalogs[i]),
        ); // ListView.builder
      },
    ); // StreamBuilder
  }

  Widget _emptyDashboard(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          const Text('🏪', style: TextStyle(fontSize: 56)),
          const SizedBox(height: 16),
          const Text('Nenhum catálogo ainda',
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary)),
          const SizedBox(height: 8),
          const Text('Toque no botão abaixo para criar\nseu primeiro catálogo.',
              textAlign: TextAlign.center,
              style:
                  TextStyle(fontSize: 14, color: AppColors.textSecondary)),
          const SizedBox(height: 28),
          ElevatedButton.icon(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CatalogFormScreen()),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.purpleSoft,
              foregroundColor: Colors.white,
              padding:
                  const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
            ),
            icon: const Icon(Icons.add_rounded),
            label: const Text('Criar Catálogo',
                style: TextStyle(fontWeight: FontWeight.w700)),
          ),
        ], // <Widget>[]
      ), // Column
    ); // Center
  }
}

class _CatalogCard extends StatelessWidget {
  final Catalog catalog;
  const _CatalogCard({required this.catalog});

  Future<void> _confirmDelete(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.darkCard,
        title: const Text('Excluir catálogo',
            style: TextStyle(color: AppColors.textPrimary)),
        content: Text(
          'Tem certeza que deseja excluir "${catalog.name}"?\nTodos os produtos serão removidos.',
          style: const TextStyle(color: AppColors.textSecondary),
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar',
                style: TextStyle(color: AppColors.textSecondary)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Excluir',
                style: TextStyle(
                    color: AppColors.danger, fontWeight: FontWeight.w700)),
          ),
        ], // actions <Widget>[]
      ),
    );
    if (confirmed == true) {
      await CatalogService.deleteCatalog(catalog.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: catalog.isActive ? AppColors.purpleSoft.withOpacity(0.4) : AppColors.darkBorder,
        ),
      ),
      child: Column(
        children: <Widget>[
          //Cabeçalho do card
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 8, 8),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        catalog.name,
                        style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: AppColors.textPrimary),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        catalog.category,
                        style: const TextStyle(
                            fontSize: 12, color: AppColors.textSecondary),
                      ),
                    ], // <Widget>[]
                  ), // Column
                ),
                Switch(
                  value: catalog.isActive,
                  onChanged: (v) =>
                      CatalogService.toggleActive(catalog.id, v),
                  activeColor: AppColors.lime,
                  activeTrackColor: AppColors.lime.withOpacity(0.3),
                  inactiveThumbColor: AppColors.textMuted,
                  inactiveTrackColor: AppColors.darkBorder,
                ),
              ], // <Widget>[]
            ), // Row
          ),
          //Chip de status
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: <Widget>[
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: catalog.isActive
                        ? AppColors.lime.withOpacity(0.15)
                        : AppColors.textMuted.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    catalog.isActive ? 'Ativo' : 'Inativo',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: catalog.isActive
                          ? AppColors.lime
                          : AppColors.textMuted,
                    ),
                  ),
                ),
              ], // <Widget>[]
            ), // Row
          ),
          const SizedBox(height: 12),
          Container(height: 1, color: AppColors.darkBorder),
          //Ações
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Row(
              children: <Widget>[
                _ActionBtn(
                  icon: Icons.inventory_2_outlined,
                  label: 'Produtos',
                  color: AppColors.purpleSoft,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => CatalogProductsScreen(
                        catalogId: catalog.id,
                        catalogName: catalog.name,
                      ),
                    ),
                  ),
                ),
                _ActionBtn(
                  icon: Icons.edit_outlined,
                  label: 'Editar',
                  color: AppColors.textSecondary,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => CatalogFormScreen(catalog: catalog),
                    ),
                  ),
                ),
                _ActionBtn(
                  icon: Icons.delete_outline_rounded,
                  label: 'Excluir',
                  color: AppColors.danger,
                  onTap: () => _confirmDelete(context),
                ),
              ], // <Widget>[]
            ), // Row
          ),
        ], // <Widget>[]
      ), // Column
    ); // Container
  }
}

class _ActionBtn extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
  const _ActionBtn(
      {required this.icon,
      required this.label,
      required this.color,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: TextButton.icon(
        onPressed: onTap,
        icon: Icon(icon, size: 16, color: color),
        label: Text(label,
            style: TextStyle(
                fontSize: 12, fontWeight: FontWeight.w600, color: color)),
        style: TextButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 8),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
    ); // Expanded
  }
}
