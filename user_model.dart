import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String id;
  final String phone;
  final String name;
  final String state;
  final String city;
  final bool verified;
  final double rating;
  final int ratingCount;
  final int activeAds;
  final DateTime? createdAt;

  const UserModel({required this.id, required this.phone, required this.name, required this.state, required this.city, this.verified = false, this.rating = 0, this.ratingCount = 0, this.activeAds = 0, this.createdAt});

  factory UserModel.fromMap(String id, Map<String, dynamic> m) => UserModel(
    id: id, phone: m['phone'] ?? '', name: m['name'] ?? 'مستخدم Hatify', state: m['state'] ?? '', city: m['city'] ?? '',
    verified: m['verified'] ?? false, rating: (m['rating'] ?? 0).toDouble(), ratingCount: m['ratingCount'] ?? 0, activeAds: m['activeAds'] ?? 0,
    createdAt: (m['createdAt'] as Timestamp?)?.toDate(),
  );

  Map<String, dynamic> toMap() => {'phone': phone, 'name': name, 'state': state, 'city': city, 'verified': verified, 'rating': rating, 'ratingCount': ratingCount, 'activeAds': activeAds, 'createdAt': createdAt == null ? FieldValue.serverTimestamp() : Timestamp.fromDate(createdAt!)};
}
