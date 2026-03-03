class Car {
  final String id;
  final String name;
  final String brand;
  final double price;
  final String imageUrl;
  final String description;

  Car({
    required this.id,
    required this.name,
    required this.brand,
    required this.price,
    required this.imageUrl,
    required this.description,
  });

  factory Car.fromMap(String id, Map<String, dynamic> map) {
    return Car(
      id: id,
      name: map['name'] ?? '',
      brand: map['brand'] ?? '',
      price: (map['price'] is num) ? (map['price'] as num).toDouble() : 0.0,
      imageUrl: map['imageUrl'] ?? '',
      description: map['description'] ?? '',
    );
  }

  Map<String, dynamic> toMap() => {
        'name': name,
        'brand': brand,
        'price': price,
        'imageUrl': imageUrl,
        'description': description,
      };
}
