import 'package:coffee_app/components/drink_details.dart';
import 'package:coffee_app/components/drink_item.dart';
import 'package:coffee_app/models/drinkmodel.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  ScrollController controller = ScrollController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            SizedBox(height: 20),
            //drink
            Expanded(
              child: ListView.builder(
                controller: controller,
                itemCount: Drinkmodel.drinks.length,
                itemBuilder: (context, index) {
                  final drink = Drinkmodel.drinks[index];
                  return AnimatedBuilder(
                    animation: controller,
                    builder: (context, child) {
                      double offset = 0;
                      if (controller.hasClients) {
                        offset = controller.offset / 100 - index;
                      }
                      offset = offset.clamp(0, 0.5);
                      return Transform.scale(
                        scale: 1 - (offset * 0.2),
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (c) => DrinkDetails()),
                            );
                          },
                          child: DrinkItem(
                            image: drink.image,
                            name: drink.name,
                            des: drink.des,
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
