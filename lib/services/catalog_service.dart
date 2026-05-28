import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import '../models/catalog.dart';

class CatalogService {
  static final _db = FirebaseFirestore.instance;

  // ── Streams ───────────────────────────────────────────────────────────────

  static Stream<List<Catalog>> ownerCatalogs(String uid) => _db
      .collection('catalogs')
      .where('ownerId', isEqualTo: uid)
      .snapshots()
      .map((s) => s.docs.map(Catalog.fromFirestore).toList());

  static Stream<List<Catalog>> activeCatalogs() => _db
      .collection('catalogs')
      .where('isActive', isEqualTo: true)
      .snapshots()
      .map((s) => s.docs.map(Catalog.fromFirestore).toList());

  static Stream<List<CatalogProduct>> catalogProducts(String catalogId) => _db
      .collection('catalogs')
      .doc(catalogId)
      .collection('products')
      .snapshots()
      .map((s) => s.docs.map(CatalogProduct.fromFirestore).toList());

  // ── Catalog CRUD ──────────────────────────────────────────────────────────

  static Future<void> createCatalog(Map<String, dynamic> data) =>
      _db.collection('catalogs').add(data);

  static Future<void> updateCatalog(String id, Map<String, dynamic> data) =>
      _db.collection('catalogs').doc(id).update(data);

  static Future<void> deleteCatalog(String id) async {
    final products = await _db
        .collection('catalogs')
        .doc(id)
        .collection('products')
        .get();
    for (final doc in products.docs) {
      await doc.reference.delete();
    }
    await _db.collection('catalogs').doc(id).delete();
  }

  static Future<void> toggleActive(String id, bool isActive) =>
      _db.collection('catalogs').doc(id).update({'isActive': isActive});

  // ── Product CRUD ──────────────────────────────────────────────────────────

  static Future<void> addProduct(
          String catalogId, Map<String, dynamic> data) =>
      _db
          .collection('catalogs')
          .doc(catalogId)
          .collection('products')
          .add(data);

  static Future<void> updateProduct(
          String catalogId, String productId, Map<String, dynamic> data) =>
      _db
          .collection('catalogs')
          .doc(catalogId)
          .collection('products')
          .doc(productId)
          .update(data);

  static Future<void> deleteProduct(
          String catalogId, String productId) =>
      _db
          .collection('catalogs')
          .doc(catalogId)
          .collection('products')
          .doc(productId)
          .delete();

  // ── Imagens — salvas em pasta local do dispositivo ────────────────────────
  //
  // As imagens ficam em:
  //   <armazenamento externo do app>/CentraLoja/
  // Visível no gerenciador de arquivos em:
  //   Android/data/com.example.centraloja/files/CentraLoja/
  //
  // O caminho local é salvo no Firestore como imageUrl/logoUrl/bannerUrl.
  // Em outros dispositivos, o caminho não existe — o SmartImage exibe fallback.

  static Future<String?> uploadImage(XFile file, String storagePath) async {
    try {
      final extDir = await getExternalStorageDirectory();
      final baseDir = extDir ?? await getApplicationDocumentsDirectory();
      final folder = Directory('${baseDir.path}/CentraLoja');
      if (!await folder.exists()) await folder.create(recursive: true);

      final ext = file.path.contains('.')
          ? file.path.split('.').last.toLowerCase()
          : 'jpg';
      final fileName =
          '${storagePath.replaceAll('/', '_')}_${DateTime.now().millisecondsSinceEpoch}.$ext';
      final dest = File('${folder.path}/$fileName');
      await dest.writeAsBytes(await file.readAsBytes());
      return dest.path;
    } catch (_) {
      return null;
    }
  }
}
