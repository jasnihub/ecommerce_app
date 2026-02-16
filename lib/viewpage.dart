import 'package:ecommerceapp/models/categorymodel.dart';
import 'package:flutter/material.dart';

class Productview extends StatelessWidget {
  Productview({super.key, required this.viewproduct});

  availablemodel viewproduct;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(Icons.share),
              SizedBox(width: 35),
              Icon(Icons.favorite),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            height: 400,
            width: 400,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: LinearGradient(
                colors: [
                  const Color.fromARGB(255, 185, 55, 99),
                  const Color.fromARGB(255, 233, 148, 176),
                ],
              ),
            ),
            child: Image.network(viewproduct.images.toString()),
          ),
          SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(
                viewproduct.title.toString(),
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              Text(
                viewproduct.price.toString(),
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          SizedBox(height: 30),
          Text(
            viewproduct.description.toString(),
            style: TextStyle(fontStyle: FontStyle.italic, fontSize: 15),
          ),
        ],
        
      ),
      
    );
  }
}
