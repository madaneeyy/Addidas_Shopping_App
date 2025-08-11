import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopping_app/components/cart_item.dart';
import 'package:shopping_app/models/cart.dart';
import 'package:shopping_app/models/shoe.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<Cart>(
      builder: (context, value, child) => Column(
        children: [
          //mycart
          Text(
            'My Cart',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
          ),
          SizedBox(height: 30),
          Expanded(
            child: ListView.builder(
              itemCount: value.getUserCart().length,
              itemBuilder: (context, index) {
                //get each shoe
                //return the cart item
                Shoe individualShoe = value.getUserCart()[index];
                return CartItem(shoe: individualShoe);
              },
            ),
          ),
        ],
      ),
    );
  }
}
