import '../models/product.dart';

class ProductRepository {
  final List<Product> _products = const [
    Product(
      id: '1',
      name: 'Wireless Headphones',
      imageUrl: 'https://picsum.photos/seed/headphones/400/300',
      price: 59.99,
    ),
    Product(
      id: '2',
      name: 'Smart Watch',
      imageUrl: 'https://picsum.photos/seed/watch/400/300',
      price: 129.49,
    ),
    Product(
      id: '3',
      name: 'Backpack',
      imageUrl: 'https://picsum.photos/seed/backpack/400/300',
      price: 39.90,
    ),
    Product(
      id: '4',
      name: 'Sneakers',
      imageUrl: 'https://picsum.photos/seed/sneakers/400/300',
      price: 79.00,
    ),
    Product(
      id: '5',
      name: 'Sunglasses',
      imageUrl: 'https://picsum.photos/seed/sunglasses/400/300',
      price: 24.50,
    ),
  ];

  List<Product> fetchProducts() => _products;
}
