part of 'cart_bloc.dart';

class CartState extends Equatable {
  final List<Product> items;
  final double total;

  const CartState({required this.items, required this.total});

  const CartState.initial() : items = const [], total = 0.0;

  CartState copyWith({List<Product>? items}) {
    final newItems = items ?? this.items;
    final newTotal = newItems.fold<double>(0.0, (sum, p) => sum + p.price);
    return CartState(items: newItems, total: newTotal);
  }

  @override
  List<Object?> get props => [items, total];
}
