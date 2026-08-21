import 'dart:typed_data';
import 'package:firebase_storage/firebase_storage.dart';

class StorageService {
  final _storage = FirebaseStorage.instance;
  Future<String> uploadAdImage(String adId, String name, Uint8List bytes) async {
    final ref = _storage.ref('ads/$adId/$name.jpg');
    await ref.putData(bytes, SettableMetadata(contentType: 'image/jpeg'));
    return ref.getDownloadURL();
  }
}
