import 'package:flutter/material.dart';
import 'constants.dart';


class ProductCard extends StatelessWidget {

  final String image;
  final String title;
  final String price;
  final bool sale;
  final String category;
  final int rating;

  const ProductCard({
    super.key,
    required this.image,
    required this.title,
    required this.price,
    required this.category,
    required this.rating,
    this.sale = false,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      margin: EdgeInsets.only(bottom: 8),

      padding: EdgeInsets.all(paddingSize),

      decoration: BoxDecoration(

        color: Colors.orange.shade50,

        borderRadius: BorderRadius.circular(cardRadius),

        border: Border.all(
          color: Colors.orange.shade100,
          width: 1,
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          Stack(
            children: [

              ClipRRect(
                borderRadius: BorderRadius.circular(20),

                child: Image.asset(
                  image,
                  height: imageHeight,
                  width: double.infinity,
                  fit: BoxFit.cover,

                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: imageHeight,
                      color: Colors.red,

                      child: Center(
                        child: Text(
                          'Ошибка',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    );
                  },
                ),
              ),


              if (sale)
                Positioned(
                  top: 8,
                  left: 8,

                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),

                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(10),
                    ),

                    child: Text(
                      "SALE",

                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),

          SizedBox(height: 10),

          Row(
            children: [

              Flexible(
                child: Text(
                  title,

                  maxLines: 1,

                  overflow: TextOverflow.ellipsis,

                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              Spacer(),

              Text(
                price,

                style: TextStyle(
                  fontSize: 14,
                  color: priceColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          SizedBox(height: 8),

          Container(

            padding: EdgeInsets.symmetric(
              horizontal: 8,
              vertical: 4,
            ),

            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(8),
            ),

            child: Text(
              category,

              style: TextStyle(
                color: Colors.white,
                fontSize: 12,
              ),
            ),
          ),

          SizedBox(height: 8),

          Row(
            children: List.generate(5, (index) {

              if (index < rating) {
                return Icon(
                  Icons.star,
                  size: 16,
                  color: Colors.orange,
                );
              }

              return Icon(
                Icons.star_border,
                size: 16,
                color: Colors.grey,
              );
            }),
          ),

          SizedBox(height: 10),


          SizedBox(
            width: double.infinity,

            child: ElevatedButton(
              onPressed: () {},

              child: Text("Купить"),
            ),
          ),

          SizedBox(height: 8),

          SizedBox(
            width: double.infinity,

            child: OutlinedButton(
              onPressed: () {},

              child: Text("В избранное"),
            ),
          ),
        ],
      ),
    );
  }
}