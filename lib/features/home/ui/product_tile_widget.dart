// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

import 'package:empty/features/home/bloc/home_bloc.dart';
import 'package:empty/features/home/model/home_produc_datamodel.dart';

class ProductTileWidget extends StatelessWidget {
  final ProductModel productModel;
  final HomeBloc homeBloc;

  const ProductTileWidget({
    super.key,
    required this.productModel,
    required this.homeBloc,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(10),
      padding: EdgeInsets.all(10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 200,
            width: double.maxFinite,
            decoration: BoxDecoration(
              color: Colors.amber.shade700,
              border: Border.all(color: Colors.black),
              borderRadius: BorderRadius.circular(10),
              image: DecorationImage(
                image: NetworkImage(productModel.imageUrl),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            productModel.name,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Text(productModel.description),
          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "\$${productModel.price.toString()}",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(width: MediaQuery.of(context).size.width * 0.56),
              IconButton(
                onPressed: () {
                  homeBloc.add(
                    HomeProductWishlistButtonClickedEvent(
                      clickedProduct: productModel,
                    ),
                  );
                },
                icon: Icon(Icons.favorite),
              ),
              IconButton(
                onPressed: () {
                  homeBloc.add(
                    HomeProductCartButtonClickedEvent(
                      clickedProduct: productModel,
                    ),
                  );
                },
                icon: Icon(Icons.shopping_bag_outlined),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
