import 'package:flutter/material.dart';
import '../../constants.dart';

import '../../modle/product.dart';
import '../../screens/details_screen.dart';
import 'product_cart.dart';

class HomeBody extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: kBackgroundColor,
      child: GridView.builder(
        padding: EdgeInsets.all(kDefaultPadding),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // عمودين
          childAspectRatio: 0.75, // نسبة العرض للارتفاع
          crossAxisSpacing: kDefaultPadding,
          mainAxisSpacing: kDefaultPadding,
        ),
        itemCount: products.length,
        itemBuilder: (context, index) => ProductCard(
          itemIndex: index,
          product: products[index],
          press: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailsScreen(product: products[index]),
              ),
            );
          },
        ),
      ),
    );
  }
}
