import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/ad_model.dart';

class FirestoreService {
  final db = FirebaseFirestore.instance;

  Stream<List<AdModel>> ads({String? brand, String? state, String? condition, String search = ''}) {
    Query<Map<String, dynamic>> q = db.collection('ads').where('sold', isEqualTo: false).orderBy('createdAt', descending: true).limit(80);
    if (brand != null && brand.isNotEmpty) q = q.where('brand', isEqualTo: brand);
    if (state != null && state.isNotEmpty) q = q.where('state', isEqualTo: state);
    if (condition != null && condition.isNotEmpty) q = q.where('condition', isEqualTo: condition);
    return q.snapshots().map((s) {
      final list = s.docs.map(AdModel.fromDoc).toList();
      if (search.trim().isEmpty) return list;
      final x = search.toLowerCase();
      return list.where((a) => '${a.brand} ${a.model} ${a.city} ${a.state}'.toLowerCase().contains(x)).toList();
    });
  }

  Stream<List<AdModel>> myAds(String uid) => db.collection('ads').where('sellerId', isEqualTo: uid).orderBy('createdAt', descending: true).snapshots().map((s) => s.docs.map(AdModel.fromDoc).toList());

  Future<String> createAd(AdModel ad) async { final ref = await db.collection('ads').add(ad.toMap()); await db.collection('users').doc(ad.sellerId).update({'activeAds': FieldValue.increment(1)}); return ref.id; }
  Future<void> deleteAd(AdModel ad) async { await db.collection('ads').doc(ad.id).delete(); await db.collection('users').doc(ad.sellerId).update({'activeAds': FieldValue.increment(-1)}); }
  Future<void> markSold(AdModel ad) async { await db.collection('ads').doc(ad.id).update({'sold': true}); }
  Future<void> incrementViews(String id) => db.collection('ads').doc(id).update({'views': FieldValue.increment(1)});
  Future<void> reportAd(String adId, String reason, String uid) => db.collection('reports').add({'adId': adId, 'reason': reason, 'reporterId': uid, 'status': 'open', 'createdAt': FieldValue.serverTimestamp()});
}
