import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import '../../models/catalog.dart';
import '../../services/catalog_service.dart';
import '../../theme/app_theme.dart';
import '../../widgets/smart_image.dart';

class CatalogProductsScreen extends StatelessWidget {
  final String catalogId;
  final String catalogName;
  const CatalogProductsScreen(
      {super.key, required this.catalogId, required this.catalogName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.dark,
      appBar: AppBar(
        backgroundColor: const Color(0xF20A192F),
        surfaceTintColor: Colors.transparent,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const Text('Produtos',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
            Text(catalogName,
                style: const TextStyle(
                    fontSize: 12, color: AppColors.textSecondary)),
          ], // <Widget>[]
        ), // Column
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showProductSheet(context, catalogId),
        backgroundColor: AppColors.purpleSoft,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add_rounded),
        label: const Text('Novo Produto',
            style: TextStyle(fontWeight: FontWeight.w700)),
      ),
      body: _body(context),
    ); // Scaffold
  }

  Widget _body(BuildContext context) {
    return StreamBuilder<List<CatalogProduct>>(
      stream: CatalogService.catalogProducts(catalogId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.purpleSoft),
          );
        }
        final products = snapshot.data ?? [];
        if (products.isEmpty) {
          return _emptyProducts();
        }
        return ListView.builder(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
          itemCount: products.length,
          itemBuilder: (_, i) => _ProductManageCard(
            product: products[i],
            catalogId: catalogId,
          ),
        ); // ListView.builder
      },
    ); // StreamBuilder
  }

  Widget _emptyProducts() {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Text('📦', style: TextStyle(fontSize: 48)),
          SizedBox(height: 14),
          Text('Nenhum produto ainda',
              style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary)),
          SizedBox(height: 8),
          Text('Toque em "Novo Produto" para adicionar.',
              style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
        ], // <Widget>[]
      ), // Column
    ); // Center
  }

  static void _showProductSheet(BuildContext context, String catalogId,
      {CatalogProduct? product}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.darkCard,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => _ProductFormSheet(
          catalogId: catalogId, product: product),
    );
  }
}

class _ProductManageCard extends StatelessWidget {
  final CatalogProduct product;
  final String catalogId;
  const _ProductManageCard(
      {required this.product, required this.catalogId});

  Future<void> _confirmDelete(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.darkCard,
        title: const Text('Excluir produto',
            style: TextStyle(color: AppColors.textPrimary)),
        content: Text('Remover "${product.name}"?',
            style: const TextStyle(color: AppColors.textSecondary)),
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
      await CatalogService.deleteProduct(catalogId, product.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.darkBorder),
      ),
      child: Row(
        children: <Widget>[
          //Imagem do produto
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: SizedBox(
              width: 68,
              height: 68,
              child: SmartImage(
                url: product.imageUrl,
                fallback: Container(
                  color: AppColors.dark,
                  alignment: Alignment.center,
                  child: const Icon(Icons.image_outlined,
                      color: AppColors.textMuted, size: 24),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          //Informações
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  product.name,
                  style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary),
                ),
                const SizedBox(height: 2),
                Text(product.category,
                    style: const TextStyle(
                        fontSize: 11, color: AppColors.textSecondary)),
                if (product.price != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    'R\$ ${product.price!.toStringAsFixed(2).replaceAll('.', ',')}',
                    style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppColors.lime),
                  ),
                ],
              ], // <Widget>[]
            ), // Column
          ),
          //Ações
          Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              IconButton(
                onPressed: () =>
                    CatalogProductsScreen._showProductSheet(
                        context, catalogId,
                        product: product),
                icon: const Icon(Icons.edit_outlined,
                    color: AppColors.textSecondary, size: 20),
                tooltip: 'Editar',
              ),
              IconButton(
                onPressed: () => _confirmDelete(context),
                icon: const Icon(Icons.delete_outline_rounded,
                    color: AppColors.danger, size: 20),
                tooltip: 'Excluir',
              ),
            ], // <Widget>[]
          ), // Row
        ], // <Widget>[]
      ), // Row
    ); // Container
  }
}

class _ProductFormSheet extends StatefulWidget {
  final String catalogId;
  final CatalogProduct? product;
  const _ProductFormSheet({required this.catalogId, this.product});

  @override
  State<_ProductFormSheet> createState() => _ProductFormSheetState();
}

class _ProductFormSheetState extends State<_ProductFormSheet> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _priceCtrl = TextEditingController();
  final _categoryCtrl = TextEditingController();
  final _picker = ImagePicker();

  XFile? _imageFile;
  bool _loading = false;

  bool get _isEditing => widget.product != null;

  @override
  void initState() {
    super.initState();
    final p = widget.product;
    _nameCtrl.text = p?.name ?? '';
    _descCtrl.text = p?.description ?? '';
    _priceCtrl.text = p?.price?.toStringAsFixed(2) ?? '';
    _categoryCtrl.text = p?.category ?? 'Cardápio';
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _descCtrl.dispose();
    _priceCtrl.dispose();
    _categoryCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      backgroundColor: AppColors.darkCard,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
                width: 36,
                height: 4,
                margin: const EdgeInsets.only(top: 12, bottom: 8),
                decoration: BoxDecoration(
                    color: AppColors.darkBorder,
                    borderRadius: BorderRadius.circular(2))),
            ListTile(
              leading: const Icon(Icons.camera_alt_rounded,
                  color: AppColors.lime),
              title: const Text('Câmera',
                  style: TextStyle(color: AppColors.textPrimary)),
              onTap: () => Navigator.pop(ctx, ImageSource.camera),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library_rounded,
                  color: AppColors.purpleSoft),
              title: const Text('Galeria',
                  style: TextStyle(color: AppColors.textPrimary)),
              onTap: () => Navigator.pop(ctx, ImageSource.gallery),
            ),
            const SizedBox(height: 8),
          ], // <Widget>[]
        ), // Column
      ),
    );
    if (source == null) return;
    final file = await _picker.pickImage(
        source: source, imageQuality: 80, maxWidth: 800);
    if (file != null) setState(() => _imageFile = file);
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    try {
      String? imageUrl = widget.product?.imageUrl;
      if (_imageFile != null) {
        final ts = DateTime.now().millisecondsSinceEpoch;
        imageUrl = await CatalogService.uploadImage(
          _imageFile!,
          'catalogs/${widget.catalogId}/products/img_$ts.jpg',
        );
      }

      final price = double.tryParse(
          _priceCtrl.text.trim().replaceAll(',', '.'));

      final data = {
        'name': _nameCtrl.text.trim(),
        'description': _descCtrl.text.trim().isEmpty
            ? null
            : _descCtrl.text.trim(),
        'price': price,
        'imageUrl': imageUrl,
        'category': _categoryCtrl.text.trim().isEmpty
            ? 'Cardápio'
            : _categoryCtrl.text.trim(),
      };

      if (_isEditing) {
        await CatalogService.updateProduct(
            widget.catalogId, widget.product!.id, data);
      } else {
        await CatalogService.addProduct(widget.catalogId, data);
      }

      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text('Erro: $e'),
              backgroundColor: AppColors.danger),
        );
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(20, 0, 20, 20 + bottomInset),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            //Handle
            Center(
              child: Container(
                  width: 36,
                  height: 4,
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                      color: AppColors.darkBorder,
                      borderRadius: BorderRadius.circular(2))),
            ),
            Text(
              _isEditing ? 'Editar Produto' : 'Novo Produto',
              style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary),
            ),
            const SizedBox(height: 20),
            //Foto do produto
            GestureDetector(
              onTap: _pickImage,
              child: Container(
                height: 120,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.dark,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                      color: AppColors.darkBorder,
                      style: BorderStyle.solid),
                ),
                clipBehavior: Clip.hardEdge,
                child: _imageFile != null
                    ? Image.file(File(_imageFile!.path),
                        fit: BoxFit.cover,
                        width: double.infinity)
                    : (widget.product?.imageUrl != null
                        ? SmartImage(
                            url: widget.product!.imageUrl,
                            fallback: Container(color: AppColors.dark),
                          )
                        : const Column(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: <Widget>[
                              Icon(Icons.add_a_photo_outlined,
                                  color: AppColors.textSecondary,
                                  size: 28),
                              SizedBox(height: 8),
                              Text('Adicionar foto do produto',
                                  style: TextStyle(
                                      color: AppColors.textSecondary,
                                      fontSize: 13)),
                            ], // <Widget>[]
                          )),
              ),
            ),
            const SizedBox(height: 14),
            //Campos
            _SheetField(
                controller: _nameCtrl,
                hint: 'Nome do produto *',
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'Campo obrigatório'
                    : null),
            const SizedBox(height: 10),
            _SheetField(
                controller: _descCtrl,
                hint: 'Descrição (opcional)'),
            const SizedBox(height: 10),
            Row(
              children: <Widget>[
                Expanded(
                  child: _SheetField(
                    controller: _priceCtrl,
                    hint: 'Preço (R\$)',
                    type: const TextInputType.numberWithOptions(decimal: true),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(
                          RegExp(r'[\d,\.]')),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _SheetField(
                    controller: _categoryCtrl,
                    hint: 'Categoria',
                  ),
                ),
              ], // <Widget>[]
            ), // Row
            const SizedBox(height: 20),
            //Botão salvar
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _loading ? null : _save,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.lime,
                  foregroundColor: AppColors.dark,
                  disabledBackgroundColor:
                      AppColors.lime.withOpacity(0.4),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  elevation: 0,
                ),
                child: _loading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                            strokeWidth: 2, color: AppColors.dark),
                      )
                    : Text(
                        _isEditing ? 'Salvar Alterações' : 'Adicionar Produto',
                        style: const TextStyle(
                            fontSize: 15, fontWeight: FontWeight.w800)),
              ),
            ),
          ], // <Widget>[]
        ), // Column
      ), // Form
    ); // Padding
  }
}

class _SheetField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final TextInputType type;
  final List<TextInputFormatter>? inputFormatters;
  final String? Function(String?)? validator;

  const _SheetField({
    required this.controller,
    required this.hint,
    this.type = TextInputType.text,
    this.inputFormatters,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: type,
      inputFormatters: inputFormatters,
      validator: validator,
      style: const TextStyle(color: AppColors.textPrimary, fontSize: 14),
      decoration: InputDecoration(
        hintText: hint,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide:
              BorderSide(color: Colors.white.withOpacity(0.15)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide:
              BorderSide(color: Colors.white.withOpacity(0.15)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide:
              const BorderSide(color: AppColors.purpleSoft, width: 1.5),
        ),
      ),
    ); // TextFormField
  }
}
