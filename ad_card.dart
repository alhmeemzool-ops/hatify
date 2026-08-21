import 'package:flutter/material.dart';
import '../models/ad_model.dart';

class AdCard extends StatelessWidget {
  final AdModel ad;
  final VoidCallback onTap;
  const AdCard({super.key, required this.ad, required this.onTap});
  @override Widget build(BuildContext context) => InkWell(onTap: onTap, borderRadius: BorderRadius.circular(16), child: Card(clipBehavior: Clip.antiAlias, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [AspectRatio(aspectRatio: 1.1, child: ad.imageUrls.isEmpty ? const Center(child: Icon(Icons.phone_android, size: 52, color: Colors.white24)) : Image.network(ad.imageUrls.first, fit: BoxFit.cover, errorBuilder: (_,__,___) => const Center(child: Icon(Icons.broken_image)))), Padding(padding: const EdgeInsets.all(12), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('${ad.brand} ${ad.model}', maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold)), const SizedBox(height: 6), Text('${ad.price} جنيه', style: const TextStyle(color: Color(0xFFD4AF37), fontWeight: FontWeight.w800)), const SizedBox(height: 4), Text('${ad.city} • ${ad.condition}', style: const TextStyle(color: Colors.white60, fontSize: 12))]))]));
}
