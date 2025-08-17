import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../models/product.dart';

part 'cart_event.dart';
part 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(const CartState.initial()) {
    on<AddToCart>(_onAdd);
    on<RemoveFromCart>(_onRemove);
    on<ClearCart>(_onClear);
  }

  void _onAdd(AddToCart event, Emitter<CartState> emit) {
    final items = List<Product>.from(state.items)..add(event.product);
    emit(state.copyWith(items: items));
  }

  void _onRemove(RemoveFromCart event, Emitter<CartState> emit) {
    final items = List<Product>.from(state.items)..remove(event.product);
    emit(state.copyWith(items: items));
  }

  void _onClear(ClearCart event, Emitter<CartState> emit) {
    emit(const CartState.initial());
  }
}
