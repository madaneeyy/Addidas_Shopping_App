import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopping_app/components/shoe_tile.dart';
import 'package:shopping_app/models/cart.dart';
import 'package:shopping_app/models/shoe.dart';

class GharPage extends StatefulWidget {
  const GharPage({super.key});

  @override
  State<GharPage> createState() => _GharPageState();
}

class _GharPageState extends State<GharPage> {
  void addShoeToCart(Shoe shoe) {
    Provider.of<Cart>(context, listen: false).addItemToCart(shoe);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Successfully added!'),
        content: Text('Check your cart'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<Cart>(
      builder: (context, value, child) => Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                suffixIcon: Icon(Icons.search, color: Colors.black, size: 20),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade300, width: 1),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.grey.shade500,
                    width: 1.5,
                  ),
                ),
                hintText: 'Search',
              ),
            ),
            SizedBox(height: 15),
            Text(
              'Your premium sports shoes are just a click away.',
              style: TextStyle(color: Colors.grey[600]),
            ),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  'Hot Picks',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text('See all', style: TextStyle(color: Colors.blue)),
              ],
            ),
            SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: value.getShoeList().length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  Shoe shoe = value.getShoeList()[index];
                  return ShoeTile(shoe: shoe, onTap: () => addShoeToCart(shoe));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
