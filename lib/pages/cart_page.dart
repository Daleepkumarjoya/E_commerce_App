import 'package:e_commerce_app/models/product_model.dart';
import 'package:flutter/material.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  void removeItemsFromCart(MyProduct pro) {
    setState(() {
      cartItems.remove(pro);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios_new, color: Colors.white),
        ),
        centerTitle: true,
        title: Text(
          "Cart Page",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: cartItems.isEmpty
          ? Center(
              child: Text(
                "Cart is Empty",
                style: TextStyle(color: Colors.deepPurple, fontSize: 30),
              ),
            )
          : Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                child: ListView.builder(
                  itemCount: cartItems.length,
                  itemBuilder: (context, index) {
                    return Padding(padding: EdgeInsets.symmetric(vertical: 10),child: ListTile(
                      style: ListTileStyle.list,
                      shape: RoundedRectangleBorder(
                        side: BorderSide(width: 1, color: Colors.deepPurple),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      leading: CircleAvatar(
                        radius: 40,
                        child: Image.asset(cartItems[index].image),
                      ),
                      title: Text(
                        cartItems[index].name,
                        style: TextStyle(color: Colors.deepPurple),
                      ),
                      subtitle: Text(
                        '\$'
                            '${cartItems[index].price}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.deepPurple,
                        ),
                      ),
                      trailing: IconButton(
                        onPressed: () {
                          removeItemsFromCart(cartItems[index]);
                        },
                        icon: Icon(
                          Icons.delete_forever_outlined,
                          color: Colors.deepPurple,
                        ),
                      ),
                    ),);
                  },
                ),
              ),
            ),
    );
  }
}
