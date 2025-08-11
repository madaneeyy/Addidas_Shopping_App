import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopping_app/models/cart.dart';
import 'package:shopping_app/models/shoe.dart';

class CartItem extends StatefulWidget {
  final Shoe shoe;
  const CartItem({super.key, required this.shoe});

  @override
  State<CartItem> createState() => _CartItemState();
}

class _CartItemState extends State<CartItem> {
  void removeItemFromCart() {
    Provider.of<Cart>(context, listen: false).removeItemFromCart(widget.shoe);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(10),
            ),
            margin: EdgeInsets.only(left: 10, right: 10),

            child: ListTile(
              leading: Image.asset(widget.shoe.imagePath),
              title: Text(widget.shoe.name),
              subtitle: Text(widget.shoe.price),
              trailing: IconButton(
                onPressed: removeItemFromCart,
                icon: Icon(Icons.delete, color: Colors.black),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
