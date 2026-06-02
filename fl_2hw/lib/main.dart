import 'package:flutter/material.dart';
import 'product_card.dart';


void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      home: Scaffold(
        backgroundColor: Colors.grey.shade200,

        appBar: AppBar(
          title: Text("Товары"),
          backgroundColor: Colors.orange,
          centerTitle: true,
        ),

        body: Padding(
          padding: EdgeInsets.all(16),

          child: Column(
            children: [

            
              Row(
                children: [

                  Expanded(
                    child: ProductCard(
                      image: "images/Nike_Air_jordan.webp",
                      title: "Nike Air Max",
                      price: "\$120",
                      sale: true,
                      category: "Shoes",
                      rating: 4,
                    ),
                  ),

                  SizedBox(width: 12),

                  Expanded(
                    child: ProductCard(
                      image: "images/leatherbag.webp",
                      title: "Leather Bag",
                      price: "\$85",
                      category: "Bags",
                      rating: 5,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 16),

              Row(
                children: [

                  Expanded(
                    child: ProductCard(
                      image: "images/headphones.webp",
                      title: "Headphones",
                      price: "\$210",
                      sale: true,
                      category: "Audio",
                      rating: 4,
                    ),
                  ),

                  SizedBox(width: 12),

                  Expanded(
                    child: ProductCard(
                      image: "images/smartwatch.webp",
                      title: "Smart Watch",
                      price: "\$150",
                      category: "Watch",
                      rating: 3,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}