import '../models/menu_model.dart';

class CartItem {
  MenuModel menu;
  int quantity;

  CartItem({required this.menu, this.quantity = 1});

  int get totalPrice => menu.price * quantity;
}

List<CartItem> cartItems = [];
