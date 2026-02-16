import 'package:ecommerceapp/cartpage.dart';
import 'package:ecommerceapp/models/categorymodel.dart';
import 'package:ecommerceapp/select.dart';
import 'package:ecommerceapp/viewpage.dart';
import 'package:flutter/material.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => __splashscreenStateState();
}

class __splashscreenStateState extends State<Splashscreen> {
//steps to add and delete items in cartpage

  List<availablemodel> cartitem = [];  // create an empty list to add or delete items

  void addtocart(availablemodel product) {  //addtocart is new function created
    // product is new instance to store the setstate
    setState(() {
      int index = cartitem.indexWhere((item) => item.title == product.title);  //item is new instance
      if (index >= 0) {
        cartitem[index].quantity++; //already in cart->increase quatity
      } else {
        cartitem.add(
          availablemodel(
            title: product.title,
            images: product.images,
            price: product.price,
            description: product.description,
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<String> categories = ["All", "Popular", "Recent", "Recommended"];
    return Scaffold(
      extendBody: true,
      appBar: AppBar(
        //title of the app
        leading: Icon(Icons.apps),
        title: Center(
          child: Column(
            children: [
              Text("hello user", style: TextStyle(fontSize: 15)),
              Text(
                "Mumbai,India",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
        actions: [
          //add more functions to appbar
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // CircleAvatar(
              //   radius: 20,
              //   backgroundImage: NetworkImage(
              //     "data:image/jpeg;base64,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",
              //   ),
              // ),
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => Cartpage(cartItems: cartitem),
                    ),
                  );
                },
                icon: Icon(Icons.shopping_cart),
              ),
            ],
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 12),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      // search bar
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: "Search",
                          prefixIcon: Icon(Icons.search),

                          border: OutlineInputBorder(
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                      height: 50,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(25),
                        color: const Color.fromARGB(255, 255, 255, 255),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 20,
                            spreadRadius: 1,
                            offset: Offset(0, 5),
                          ),
                        ],
                      ),
                    ),
                  ),

                  Container(
                    // button near search bar
                    height: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: const Color.fromARGB(255, 226, 125, 159),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Icon(Icons.menu_rounded, size: 24),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 3),
            Stack(
              // container with image
              children: [
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Container(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,

                      children: [
                        Text(
                          "BIG SALE",
                          style: TextStyle(fontSize: 22, color: Colors.white),
                        ),
                        SizedBox(height: 8),
                        Text(
                          "Offers on all products",
                          style: TextStyle(color: Colors.white),
                        ),
                        SizedBox(height: 8),
                        Text(
                          "Lock the best price deal",
                          style: TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                    margin: EdgeInsets.only(top: 50),
                    height: 200,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      gradient: LinearGradient(
                        colors: [
                          const Color.fromARGB(255, 185, 55, 99),
                          const Color.fromARGB(255, 233, 148, 176),
                        ],
                      ),
                    ),
                  ),
                ),

                Positioned(
                  top: -20,
                  left: 24,

                  child: Container(
                    width: 190,
                    height: 260,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Image.asset(
                      "asset/bgg-removebg-preview.png",
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 15),
            Align(
              alignment: AlignmentGeometry.centerLeft,
              child: Text(
                "Categories",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: SizedBox(
                height: 150,
                child: ListView.builder(
                  itemCount: categories.length,
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 22.0,
                        vertical: 45,
                      ),
                      child: Container(
                        height: 110,
                        width: 110,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Colors.pink.shade100,
                        ),

                        child: Center(
                          child: Text(
                            categories[index],
                            style: TextStyle(fontSize: 15),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

            SizedBox(
              height: 280,
              child: Expanded(
                child: GridView.builder(
                  itemCount: featured.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                  ),
                  itemBuilder: (BuildContext context, int index) {
                    var producttttt = featured[index];

                    return Column(
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    Productview(viewproduct: producttttt),
                              ),
                            );
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              color: const Color.fromARGB(255, 219, 139, 166),
                              height: 150,
                              child: Image.network(
                                producttttt.images.toString(),
                              ),
                            ),
                          ),
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(producttttt.title.toString()),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text("data"),
                                IconButton(
                                  onPressed: () {
                                    addtocart(producttttt);
                                  },

                                  icon: Icon(Icons.shopping_bag),

                                  //                   () {
                                  //                     // final updatedCart=await Navigator.push(
                                  //                     //   context, MaterialPageRoute(
                                  //                     //     builder: (_) =>Cartpage(cartItems:cartitem)));

                                  // //            final updatedCart = await Navigator.push(
                                  // //           context,
                                  // // MaterialPageRoute(
                                  // //   builder: (_) => CartPageeeee(cartItems: cartItems),
                                  // // ),

                                  //                   },
                                ),
                              ],
                            ),
                          ],
                        ),

                        // Expanded(child: SizedBox(height: 2)),
                        // Row(
                        //   children: [
                        //     Expanded(child: Text(producttttt.title.toString())),
                        //     Expanded(
                        //       child: IconButton(onPressed:  () {

                        //       }, icon: Icon(Icons.shopping_bag)),
                        //     )
                        //   ],
                        // ),SizedBox(height: 20),
                        // Expanded(child: Text(producttttt.price.toString())),
                      ],
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
      // bottomNavigationBar: Container(
      //   color: Colors.amber,
      //   child: Icon(Icons.import_contacts)),
    );
  }
}
