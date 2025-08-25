import 'package:flutter/cupertino.dart';
import 'package:sneaker_shop/models/shoe.dart';

class Cart extends ChangeNotifier{

  List<Shoe> shoeShop = [
    Shoe(
        name: 'Premium Sneaker',
        price: '350',
        ImagePath: 'assets/images/2.png',
        description: 'The Forward-thinking design of his latest signature shoes.'
    ),
    Shoe(
        name: 'Air Jordan',
        price: '240',
        ImagePath: 'assets/images/4.png',
        description: 'Bouncy cushioning is paired with soft yet supportive foam for the long walk'
    ),
    Shoe(
        name: 'Red Jordans',
        price: '750',
        ImagePath: 'assets/images/3.png',
        description: 'A secure midfoot strap is suited for scoring binges and defensive play'
    ),
    Shoe(
        name: 'Classic Whites',
        price: '200',
        ImagePath: 'assets/images/1.png',
        description: 'TBringing you the classic ones to match the Timepiece of Classics.'
    )
  ];

  List<Shoe> userCart = [];

  List<Shoe> getShoeList() {
    return shoeShop;
  }

  List<Shoe> getUserCart() {
    return userCart;
  }

  void addToCart(Shoe shoe) {
    userCart.add(shoe);
    notifyListeners();
  }

  void removeFromCart(Shoe shoe) {
    userCart.remove(shoe);
    notifyListeners();
  }
}