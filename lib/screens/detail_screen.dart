import 'package:flutter/material.dart';
import '../models/car.dart';

class DetailScreen extends StatelessWidget {
  final Car car;
  const DetailScreen({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Chi tiết xe')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                car.imageUrl,
                width: double.infinity,
                height: 200,
                fit: BoxFit.cover,
                errorBuilder: (ctx, err, stack) => Container(
                  height: 200,
                  color: Colors.grey[300],
                  child: const Icon(Icons.directions_car, size: 64),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(car.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text(car.brand, style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 12),
            Text('Giá: \$${car.price.toStringAsFixed(0)}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),
            const Text('Mô tả', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text(car.description),
          ],
        ),
      ),
    );
  }
}
