import 'package:flutter/material.dart';

class DrinkItem extends StatelessWidget {
  const DrinkItem({
    super.key,
    required this.image,
    required this.name,
    required this.des,
  });
  final String name;
  final String des;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 14),
          child: Card(
            elevation: 9,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(12),
            ),
            color: const Color.fromARGB(255, 179, 124, 104),
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 70, horizontal: 140),
              child: Row(),
            ),
          ),
        ),
        Positioned(
          top: -15,
          bottom: 20,
          left: 20,
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              Container(
                width: 70,
                height: 20,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade900,
                      blurRadius: 30,
                      spreadRadius: 2,
                    ),
                  ],
                ),
              ),
              Image.asset(image, fit: BoxFit.contain),
              SizedBox(height: 40),
            ],
          ),
        ),
        Positioned(
          top: 45,
          bottom: 30,
          right: 60,
          left: 140,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
              ),
              Text(des, style: TextStyle(fontWeight: FontWeight.normal)),
            ],
          ),
        ),
        Positioned(
          top: 93,
          bottom: 30,
          right: 30,
          child: Container(
            padding: EdgeInsets.all(3),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.black45),
            ),
            child: Icon(Icons.arrow_forward),
          ),
        ),
      ],
    );
  }
}
