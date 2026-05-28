import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../models/catalog.dart';
import '../../services/auth_service.dart';
import '../../services/catalog_service.dart';
import '../../theme/app_theme.dart';
import '../../widgets/smart_image.dart';

const _categories = [
  'Alimentação',
  'Moda',
  'Serviços',
  'Eletrônicos',
  'Beleza & Saúde',
  'Pet Shop',
  'Esportes',
  'Papelaria',
  'Outros',
];

class CatalogFormScreen extends StatefulWidget {
  final Catalog? catalog;
  const CatalogFormScreen({super.key, this.catalog});

  @override
  State<CatalogFormScreen> createState() => _CatalogFormScreenState();
}

class _CatalogFormScreenState extends State<CatalogFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _whatsappCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _picker = ImagePicker();

  late String _selectedCategory;
  XFile? _logoFile;
  XFile? _bannerFile;
  bool _loading = false;

  bool get _isEditing => widget.catalog != null;

  @override
  void initState() {
    super.initState();
    final c = widget.catalog;
    _nameCtrl.text = c?.name ?? '';
    _whatsappCtrl.text = c?.whatsapp ?? '';
    _descCtrl.text = c?.description ?? '';
    _selectedCategory = c?.category ?? _categories.first;
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _whatsappCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickImage({required bool isLogo}) async {
    final source = await _showSourceSheet();
    if (source == null) return;
    final file = await _picker.pickImage(
        source: source, imageQuality: 80, maxWidth: 1200);
    if (file == null) return;
    setState(() {
      if (isLogo) {
        _logoFile = file;
      } else {
        _bannerFile = file;
      }
    });
  }

  Future<ImageSource?> _showSourceSheet() => showModalBottomSheet<ImageSource>(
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

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    try {
      final uid = AuthService.currentUser!.uid;
      final ts = DateTime.now().millisecondsSinceEpoch;

      String? logoUrl = widget.catalog?.logoUrl;
      String? bannerUrl = widget.catalog?.bannerUrl;

      if (_logoFile != null) {
        logoUrl = await CatalogService.uploadImage(
            _logoFile!, 'catalogs/$uid/logo_$ts.jpg');
      }
      if (_bannerFile != null) {
        bannerUrl = await CatalogService.uploadImage(
            _bannerFile!, 'catalogs/$uid/banner_$ts.jpg');
      }

      final data = {
        'ownerId': uid,
        'name': _nameCtrl.text.trim(),
        'whatsapp': _whatsappCtrl.text.trim(),
        'category': _selectedCategory,
        'description': _descCtrl.text.trim(),
        'logoUrl': logoUrl,
        'bannerUrl': bannerUrl,
        'rating': widget.catalog?.rating ?? 5.0,
        'isActive': widget.catalog?.isActive ?? true,
      };

      if (_isEditing) {
        await CatalogService.updateCatalog(widget.catalog!.id, data);
      } else {
        await CatalogService.createCatalog(data);
      }

      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text('Erro ao salvar: $e'),
              backgroundColor: AppColors.danger),
        );
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.dark,
      appBar: AppBar(
        backgroundColor: const Color(0xF20A192F),
        surfaceTintColor: Colors.transparent,
        title: Text(_isEditing ? 'Editar Catálogo' : 'Novo Catálogo',
            style: const TextStyle(fontWeight: FontWeight.w700)),
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
        ),
      ),
      body: _body(),
    ); // Scaffold
  }

  Widget _body() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 40),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            //Foto de capa
            _sectionTitle('Foto de Capa (Banner)'),
            const SizedBox(height: 8),
            GestureDetector(
              onTap: () => _pickImage(isLogo: false),
              child: Container(
                height: 160,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.darkCard,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.darkBorder),
                ),
                clipBehavior: Clip.hardEdge,
                child: _ImagePreview(
                  file: _bannerFile,
                  url: widget.catalog?.bannerUrl,
                  placeholder: const Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Icon(Icons.add_photo_alternate_outlined,
                          color: AppColors.textSecondary, size: 32),
                      SizedBox(height: 8),
                      Text('Toque para adicionar banner',
                          style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 13)),
                    ], // <Widget>[]
                  ), // Column
                ),
              ),
            ),
            const SizedBox(height: 20),
            //Logo
            _sectionTitle('Logo da Loja'),
            const SizedBox(height: 8),
            GestureDetector(
              onTap: () => _pickImage(isLogo: true),
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: AppColors.darkCard,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.darkBorder, width: 2),
                ),
                clipBehavior: Clip.hardEdge,
                child: _ImagePreview(
                  file: _logoFile,
                  url: widget.catalog?.logoUrl,
                  placeholder: const Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Icon(Icons.add_a_photo_outlined,
                          color: AppColors.textSecondary, size: 26),
                      SizedBox(height: 4),
                      Text('Logo',
                          style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 11)),
                    ], // <Widget>[]
                  ), // Column
                ),
              ),
            ),
            const SizedBox(height: 28),
            //Campos do formulário
            _buildField(
              label: 'Nome do catálogo *',
              controller: _nameCtrl,
              hint: 'Ex: Hamburgueria do João',
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Campo obrigatório' : null,
            ),
            const SizedBox(height: 16),
            _buildField(
              label: 'WhatsApp (com DDD, sem espaços) *',
              controller: _whatsappCtrl,
              hint: '11999990000',
              type: TextInputType.phone,
              validator: (v) => (v == null || v.trim().length < 10)
                  ? 'Número inválido'
                  : null,
            ),
            const SizedBox(height: 16),
            //Categoria
            _sectionTitle('Categoria *'),
            const SizedBox(height: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.07),
                borderRadius: BorderRadius.circular(999),
                border: Border.all(
                    color: Colors.white.withOpacity(0.15)),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _selectedCategory,
                  isExpanded: true,
                  dropdownColor: AppColors.darkCard,
                  style: const TextStyle(
                      color: AppColors.textPrimary, fontSize: 14),
                  icon: const Icon(Icons.keyboard_arrow_down_rounded,
                      color: AppColors.textSecondary),
                  items: _categories
                      .map((c) => DropdownMenuItem(
                          value: c,
                          child: Text(c,
                              style: const TextStyle(
                                  color: AppColors.textPrimary))))
                      .toList(),
                  onChanged: (v) =>
                      setState(() => _selectedCategory = v!),
                ),
              ),
            ),
            const SizedBox(height: 16),
            _buildField(
              label: 'Descrição',
              controller: _descCtrl,
              hint: 'Fale um pouco sobre o seu negócio...',
              maxLines: 3,
            ),
            const SizedBox(height: 36),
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
                  padding: const EdgeInsets.symmetric(vertical: 16),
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
                    : Text(_isEditing ? 'Salvar Alterações' : 'Criar Catálogo',
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w800)),
              ),
            ),
          ], // <Widget>[]
        ), // Column
      ), // Form
    ); // SingleChildScrollView
  }

  Widget _sectionTitle(String text) {
    return Text(
      text,
      style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: AppColors.textSecondary),
    );
  }

  Widget _buildField({
    required String label,
    required TextEditingController controller,
    required String hint,
    TextInputType type = TextInputType.text,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        _sectionTitle(label),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          keyboardType: type,
          maxLines: maxLines,
          style: const TextStyle(color: AppColors.textPrimary),
          validator: validator,
          decoration: InputDecoration(
            hintText: hint,
            contentPadding: EdgeInsets.symmetric(
                horizontal: 20,
                vertical: maxLines > 1 ? 14 : 0),
            border: OutlineInputBorder(
              borderRadius: maxLines > 1
                  ? BorderRadius.circular(16)
                  : BorderRadius.circular(999),
              borderSide:
                  BorderSide(color: Colors.white.withOpacity(0.15)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: maxLines > 1
                  ? BorderRadius.circular(16)
                  : BorderRadius.circular(999),
              borderSide:
                  BorderSide(color: Colors.white.withOpacity(0.15)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: maxLines > 1
                  ? BorderRadius.circular(16)
                  : BorderRadius.circular(999),
              borderSide:
                  const BorderSide(color: AppColors.lime, width: 1.5),
            ),
          ),
        ),
      ], // <Widget>[]
    ); // Column
  }
}

class _ImagePreview extends StatelessWidget {
  final XFile? file;
  final String? url;
  final Widget placeholder;
  const _ImagePreview(
      {required this.file, required this.url, required this.placeholder});

  @override
  Widget build(BuildContext context) {
    if (file != null) {
      return Image.file(File(file!.path),
          fit: BoxFit.cover, width: double.infinity, height: double.infinity);
    }
    if (url != null && url!.isNotEmpty) {
      return SmartImage(
        url: url,
        width: double.infinity,
        height: double.infinity,
        fallback: Container(color: AppColors.darkCard),
      );
    }
    return Center(child: placeholder);
  }
}
