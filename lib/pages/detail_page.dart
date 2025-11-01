import 'package:e_commerce_app/models/product_model.dart';
import 'package:flutter/material.dart';

class DetailPage extends StatefulWidget {
  final MyProduct product;
  const DetailPage({super.key, required this.product});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  late String buttonText = 'Add To Cart';
  int quantity = 1;

  void addItemsToCart(MyProduct prod) {
    cartItems.add(prod);
  }
  void increment(){
    quantity++;
  }
  int decrement(){
    if(quantity == 1){
      return 1;
    }else{
      quantity--;
    }
    return 1;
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
        title: Text("Detail Page", style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30).copyWith(
                  topLeft: Radius.circular(0),
                  topRight: Radius.circular(0),
                ),
                boxShadow: [BoxShadow(spreadRadius: 2, blurRadius: 4)],
              ),
              height: MediaQuery.of(context).size.height / 3,
              width: MediaQuery.of(context).size.width,
              child: Image.asset(widget.product.image),
            ),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text(
                  widget.product.name.toUpperCase(),
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(onPressed: (){
                      setState(() {
                        decrement();
                      });
                    }, icon: Icon(Icons.remove)),
                    Text("$quantity",style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple,
                    ),),
                    IconButton(onPressed: (){
                      setState(() {
                        increment();
                      });
                    }, icon: Icon(Icons.add)),
                  ],
                )
              ],
            ),
            SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 15),
              child: Text(
                widget.product.desc,
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.deepPurple.shade400,
                ),
              ),
            ),
          ],
        ),
      ),
      bottomSheet: BottomAppBar(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 20),
          alignment: Alignment.center,
          width: double.infinity,
          height: MediaQuery.of(context).size.height / 10,
          decoration: BoxDecoration(
            color: Colors.deepPurple,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '\$'
                '${widget.product.price*quantity}',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              ElevatedButton.icon(
                onPressed: () {
                  cartItems.contains(widget.product)
                      ? ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              "${widget.product.name}  Already Exist",
                            ),
                          ),
                        )
                      : setState(() {
                          addItemsToCart(widget.product);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                "${widget.product.name} is Added In Cart",
                              ),
                            ),
                          );
                          buttonText = 'Product Added';
                        });

                },
                label: Text(buttonText),
                icon: Icon(Icons.send, color: Colors.deepPurple),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
