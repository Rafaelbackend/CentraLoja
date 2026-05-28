import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../state/cart_state.dart';
import '../theme/app_theme.dart';

class CartPanel extends StatelessWidget {
  const CartPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartState>();

    return Container(
      width: MediaQuery.of(context).size.width * 0.92 > 380
          ? 380
          : MediaQuery.of(context).size.width * 0.92,
      decoration: const BoxDecoration(
        color: AppColors.darkCard,
        border: Border(left: BorderSide(color: AppColors.darkBorder)),
      ),
      child: Column(
        children: <Widget>[
          _CartHeader(),
          Expanded(child: _CartItems(items: cart.items)),
          _CartFooter(cart: cart),
        ], // <Widget>[]
      ), // Column
    ); // Container
  }
}

class _CartHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.darkBorder)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          const Text(
            '🛒 Meu Pedido',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),
          GestureDetector(
            onTap: () => Navigator.of(context).pop(),
            child: const Icon(
              Icons.close,
              color: AppColors.textSecondary,
              size: 22,
            ),
          ),
        ], // <Widget>[]
      ), // Row
    ); // Container
  }
}

class _CartItems extends StatelessWidget {
  final Map<String, CartItem> items;

  const _CartItems({required this.items});

  @override
  Widget build(BuildContext context) {
    final activeItems =
        items.values.where((i) => i.quantity > 0).toList();

    if (activeItems.isEmpty) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text('🛒', style: TextStyle(fontSize: 48)),
            SizedBox(height: 12),
            Text(
              'Seu carrinho está vazio',
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 14,
              ),
            ),
          ], // <Widget>[]
        ), // Column
      ); // Center
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: activeItems.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (context, i) {
        final item = activeItems[i];
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: AppColors.dark,
            border: Border.all(color: AppColors.darkBorder),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  item.name,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              Text(
                '×${item.quantity}',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColors.lime,
                ),
              ),
            ], // <Widget>[]
          ), // Row
        ); // Container
      },
    ); // ListView.separated
  }
}

class _CartFooter extends StatelessWidget {
  final CartState cart;

  const _CartFooter({required this.cart});

  Future<void> _openWhatsApp(BuildContext context) async {
    final url = Uri.parse(cart.buildWhatsAppUrl());
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Não foi possível abrir o WhatsApp')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppColors.darkBorder)),
      ),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton.icon(
          onPressed: cart.isEmpty ? null : () => _openWhatsApp(context),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.lime,
            disabledBackgroundColor: AppColors.lime.withOpacity(0.3),
            foregroundColor: AppColors.dark,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(999),
            ),
            elevation: 0,
          ),
          icon: const Text('📲', style: TextStyle(fontSize: 16)),
          label: const Text(
            'Pedir via WhatsApp',
            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
          ),
        ),
      ), // SizedBox
    ); // Container
  }
}
