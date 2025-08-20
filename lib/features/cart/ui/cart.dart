import 'package:empty/features/cart/bloc/cart_bloc.dart';
import 'package:empty/features/cart/ui/cartTile.dart';
import 'package:empty/features/home/ui/product_tile_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final CartBloc cartbloc = CartBloc();
  @override
  void initState() {
    cartbloc.add(CartInitialEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Cart Items ")),
      body: BlocConsumer<CartBloc, CartState>(
        bloc: cartbloc,
        listener: (context, state) {},
        listenWhen: (previous, current) => current is CartActionState,
        buildWhen: (previous, current) => current is! CartActionState,
        builder: (context, state) {
          switch (state.runtimeType) {
            case CartSuccesState:
              final successState = state as CartSuccesState;
              return ListView.builder(
                itemCount: successState.cartitems.length,
                itemBuilder: (context, index) {
                  return CartTileWidgets(
                    productModel: successState.cartitems[index],
                    cartBloc: cartbloc,
                  );
                },
              );

            default:
          }
          return Container();
        },
      ),
    );
  }
}
