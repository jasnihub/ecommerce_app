import 'package:ecommerceapp/models/categorymodel.dart';
import 'package:ecommerceapp/profile.dart';
import 'package:flutter/material.dart';

class Cartpage extends StatefulWidget {
  const Cartpage({super.key, required this.cartItems});
  final List<availablemodel> cartItems;

  @override
  State<Cartpage> createState() => _CartpageState();
}

class _CartpageState extends State<Cartpage> {
  late List<availablemodel> cart; // add /delete items in cartpage

  @override
  void initState() {
    //  runs before the ui is shown on screen
    super.initState();
    cart = widget.cartItems; // new widget created
  }

  double get totalPrice {
    double total = 0;

    for (var item in cart) {
      total += item.price * item.quantity;
    }
    return total;
  }

  void increaseQty(int index) {
    setState(() {
      cart[index].quantity++;
    });
  }

  void decreaseQty(int index) {
    setState(() {
      if (cart[index].quantity > 1) {
        cart[index].quantity--;
      }
    });
  }

  void removeItem(int index) {
    setState(() => cart.removeAt(index));
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: () {
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back)),
        title: Center(
          child: Column(
            children: [
              Text(
                "Cart",
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
        actions: [
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundImage: NetworkImage(
                  "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ9p_svIjwA810BURgFBTU0V6fNjiU9MRbUXQ&s",
                ),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: cart.length,
              itemBuilder: (context, index) {
                var addtocart = cart[index];
                return Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Container(
                    height: 90,
                    child: Card(
                      child: ListTile(
                        leading: Image.network(
                          addtocart.images.toString(),
                          height: 75,
                        ),
                        title: Text(addtocart.title.toString()),
                        subtitle: Text("₹${addtocart.price}"),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              onPressed: () => decreaseQty(index),
                              icon: Icon(Icons.remove),
                            ),
                            Text(addtocart.quantity.toString()),

                            IconButton(
                              onPressed: () => increaseQty(index),
                              icon: Icon(Icons.add),
                            ),
                            IconButton(
                              onPressed: () => removeItem(index),
                              icon: Icon(Icons.delete),
                              color: Colors.red,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          SizedBox(
            height: 300,

            child: Padding(
              padding: const EdgeInsets.only(left: 20, top: 55, bottom: 175),
              child: Container(
                height: 20,

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("TOTAL", style: TextStyle(fontSize: 20)),
                        SizedBox(height: 10),
                        Text(
                          "₹ ${totalPrice.toStringAsFixed(2)}",
                          style: TextStyle(fontSize: 20),
                        ),
                      ],
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.pink.shade300,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 60,
                          vertical: 30,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                        elevation: 8,
                      ),
                      onPressed: () {},
                      child: Text(
                        "PAY NOW",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),

      bottomNavigationBar: Container(
        height: 45,
        color: Colors.white,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Icon(Icons.home,size: 30,),

            Icon(Icons.shopping_cart,size: 30,),
            IconButton(
              onPressed: () {
                Navigator.push(
                  context, MaterialPageRoute(builder:(_)=>Profile()));
              }, icon: Icon(Icons.person)),
          ],
        ),
      ),
    );
  }
}
