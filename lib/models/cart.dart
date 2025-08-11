import 'package:flutter/material.dart';
import 'package:shopping_app/models/shoe.dart';

class Cart extends ChangeNotifier {
  List<Shoe> shoeList = [
    Shoe(
      name: 'Stan Smith Shoes',
      price: 'Rs5 399.50',
      imagePath: 'assets/images/Shoes 1.png',
      description: 'Men Orginals',
    ),
    Shoe(
      name: 'Duramo RC2 Running Shoes',
      price: 'Rs 3 359.50',
      imagePath: 'assets/images/shoes2.png',
      description: 'Men Running',
    ),
    Shoe(
      name: 'Flowboost Shoes',
      price: 'Rs 6 599.50',
      imagePath: 'assets/images/shoes3.png',
      description: 'Women Lifestyle',
    ),
    Shoe(
      name: 'Flowboost Shoes',
      price: 'Rs 6 599.50',
      imagePath: 'assets/images/shoes4.png',
      description: 'Women sportswear',
    ),
    Shoe(
      name: 'Runfalcon 3.0 Shoes',
      price: 'Rs 3 959.50',
      imagePath: 'assets/images/shoes5.png',
      description: 'Women Running',
    ),
    Shoe(
      name: 'Galaxy 6 Shoes',
      price: 'Rs 3 599.50',
      imagePath: 'assets/images/shoes6.png',
      description: 'Men Running',
    ),
  ];
  List<Shoe> userCart = [];
  List<Shoe> getShoeList() {
    return shoeList;
  }

  List<Shoe> getUserCart() {
    return userCart;
  }

  void addItemToCart(Shoe shoe) {
    userCart.add(shoe);
    notifyListeners();
  }

  void removeItemFromCart(Shoe shoe) {
    userCart.remove(shoe);
    notifyListeners();
  }
}
