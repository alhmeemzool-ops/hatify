import 'package:cloud_firestore/cloud_firestore.dart';

class AdModel {
  final String id;
  final String sellerId;
  final String sellerName;
  final String brand;
  final String model;
  final int price;
  final String condition;
  final String state;
  final String city;
  final String description;
  final String ram;
  final String storage;
  final List<String> imageUrls;
  final String sellerPhone;
  final bool sold;
  final bool featured;
  final int views;
  final DateTime? createdAt;

  const AdModel({required this.id, required this.sellerId, required this.sellerName, required this.brand, required this.model, required this.price, required this.condition, required this.state, required this.city, required this.description, required this.ram, required this.storage, required this.imageUrls, required this.sellerPhone, this.sold = false, this.featured = false, this.views = 0, this.createdAt});

  factory AdModel.fromDoc(DocumentSnapshot<Map<String, dynamic>> d) {
    final m = d.data()!;
    return AdModel(id: d.id, sellerId: m['sellerId'] ?? '', sellerName: m['sellerName'] ?? '', brand: m['brand'] ?? '', model: m['model'] ?? '', price: (m['price'] ?? 0).toInt(), condition: m['condition'] ?? 'مستعمل', state: m['state'] ?? '', city: m['city'] ?? '', description: m['description'] ?? '', ram: m['ram'] ?? '', storage: m['storage'] ?? '', imageUrls: List<String>.from(m['imageUrls'] ?? const []), sellerPhone: m['sellerPhone'] ?? '', sold: m['sold'] ?? false, featured: m['featured'] ?? false, views: (m['views'] ?? 0).toInt(), createdAt: (m['createdAt'] as Timestamp?)?.toDate());
  }

  Map<String, dynamic> toMap() => {'sellerId': sellerId, 'sellerName': sellerName, 'brand': brand, 'model': model, 'price': price, 'condition': condition, 'state': state, 'city': city, 'description': description, 'ram': ram, 'storage': storage, 'imageUrls': imageUrls, 'sellerPhone': sellerPhone, 'sold': sold, 'featured': featured, 'views': views, 'createdAt': createdAt == null ? FieldValue.serverTimestamp() : Timestamp.fromDate(createdAt!)};
}
