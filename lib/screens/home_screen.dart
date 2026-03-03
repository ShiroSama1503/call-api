import 'package:flutter/material.dart';
import '../models/car.dart';
import '../services/car_service.dart';
import '../widgets/car_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final CarService _service = CarService();
  late Future<List<Car>> _future;

  @override
  void initState() {
    super.initState();
    _load();
  }

  void _load() {
    _future = _loadAndFetch();
  }

  Future<List<Car>> _loadAndFetch() async {
    try {
      await _service.seedIfEmpty();
      return await _service.fetchCars();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TH3 - Dương Hồng Phúc - 2351060479'),
        actions: [
          IconButton(
            tooltip: 'Simulate Error',
            icon: const Icon(Icons.wifi_off),
            onPressed: () {
              _service.setFailOnce(true);
              setState(() {
                _load();
              });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Next fetch will simulate a network error')),
              );
            },
          )
        ],
      ),
      body: FutureBuilder<List<Car>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('Đã có lỗi khi tải dữ liệu.', style: TextStyle(fontSize: 16)),
                    const SizedBox(height: 12),
                    Text(snapshot.error.toString()),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _load();
                        });
                      },
                      child: const Text('Thử lại'),
                    )
                  ],
                ),
              ),
            );
          }

          final cars = snapshot.data ?? [];
          if (cars.isEmpty) {
            return const Center(child: Text('Không có dữ liệu xe.'));
          }

          return ListView.builder(
            itemCount: cars.length,
            itemBuilder: (context, index) => CarCard(car: cars[index]),
          );
        },
      ),
    );
  }
}
