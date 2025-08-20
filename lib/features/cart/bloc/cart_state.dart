part of 'cart_bloc.dart';

@immutable
sealed class CartState {}

abstract class CartActionState extends CartState {}

final class CartInitial extends CartState {}

class CartSuccesState extends CartState {
  final List<ProductModel> cartitems;

  CartSuccesState({required this.cartitems});
}
