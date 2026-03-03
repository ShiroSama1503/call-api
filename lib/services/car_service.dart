import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/car.dart';

class CarService {
  
  // You can call [setFailOnce(true)] to simulate a transient network error on the
  // next fetch (useful to demonstrate Error + Retry UI).
  bool _failOnce = false;

  void setFailOnce(bool v) => _failOnce = v;

  Future<List<Car>> fetchCars() async {
    // simulate network latency
    await Future.delayed(const Duration(seconds: 1));
    if (_failOnce) {
      _failOnce = false;
      throw Exception('Simulated network error');
    }
    try {
      final uri = Uri.parse('https://myfakeapi.com/api/cars/');
      final resp = await http.get(uri).timeout(const Duration(seconds: 6));
      if (resp.statusCode != 200) {
        throw Exception('Network error: ${resp.statusCode}');
      }

      final Map<String, dynamic> body = json.decode(resp.body) as Map<String, dynamic>;
      final List<dynamic> data = body['cars'] as List<dynamic>? ?? [];

      return data.map((e) {
        final map = e as Map<String, dynamic>;
        final id = map['id']?.toString() ?? '';

        double parsePrice(dynamic p) {
          if (p == null) return 0.0;
          if (p is num) return p.toDouble();
          if (p is String) {
            final cleaned = p.replaceAll(RegExp(r'[^0-9\.]'), '');
            return double.tryParse(cleaned) ?? 0.0;
          }
          return 0.0;
        }

        final priceVal = parsePrice(map['price']);
        final description = '${map['car_color'] ?? ''} • ${map['car_model_year'] ?? ''} • VIN: ${map['car_vin'] ?? ''}';

        return Car.fromMap(id, {
          'name': map['car'] ?? map['name'] ?? '',
          'brand': map['car_model'] ?? map['brand'] ?? '',
          'price': priceVal,
          'imageUrl': map['image'] ?? 'https://via.placeholder.com/300x180.png?text=Car',
          'description': description,
        });
      }).toList();
    } catch (e) {
      // propagate a readable error
      throw Exception('Không thể tải dữ liệu từ mạng: ${e.toString()}');
    }
  }

  Future<void> seedIfEmpty() async {}
}

