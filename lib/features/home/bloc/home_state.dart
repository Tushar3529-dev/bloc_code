part of 'home_bloc.dart';

@immutable
sealed class HomeState {}

abstract class HomaeActionState extends HomeState {}

final class HomeInitial extends HomeState {}

class HomeLoadingState extends HomeState {}

class HomeLoadedSuccessState extends HomeState {
  final List<ProductModel> products;

  HomeLoadedSuccessState({required this.products});
}

class HomeErrorState extends HomeState {}

class HomeNaviagateToWishlistPageActionState extends HomaeActionState {}

class HomeNaviagateToCartPageActionState extends HomaeActionState {}

class HomeProductItemWishlistActionState extends HomaeActionState {}

class HomeProductItemCartActionState extends HomaeActionState {}
