import 'package:coffee_app/components/quantity_wedget.dart';
import 'package:coffee_app/components/toggle_wedget.dart';
import 'package:coffee_app/models/drinkmodel.dart';
import 'package:flutter/material.dart';

class DrinkDetails extends StatefulWidget {
  const DrinkDetails({super.key});

  @override
  State<DrinkDetails> createState() => _DrinkDetailsState();
}

class _DrinkDetailsState extends State<DrinkDetails> {
  final PageController _controller = PageController(viewportFraction: 0.50);
  double _currentPage = 0;
  int selectedIndex = 0;
  int? selectedSize;
  bool isSelectedSize = false;
  double drinkSize = 1.1;
  final sizes = [
    {"title": "S", "iconSize": 18.0},
    {"title": "M", "iconSize": 24.0},
    {"title": "L", "iconSize": 30.0},
    {"title": "More", "iconSize": 30.0},
  ];

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      setState(() {
        _currentPage = _controller.page ?? 1;
      });
    });
  }

  final drinks = Drinkmodel.drinks;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Positioned(
            top: 50,
            left: 20,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      drinks[_currentPage.round()].name,
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(drinks[_currentPage.round()].des),
                  ],
                ),
                Text(
                  "£${drinks[_currentPage.round()].price}",
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          PageView.builder(
            controller: _controller,
            itemCount: drinks.length,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              final scale = drinkSize - (_currentPage - index).abs() * 1;
              final translateY = (_currentPage - index).abs() * 400;
              return Transform.translate(
                offset: Offset(translateY, 0),
                child: Transform.scale(
                  scale: scale.clamp(0.5, 1.0),
                  child: Column(
                    children: [
                      Stack(
                        children: [
                          Positioned(
                            bottom: 180,
                            right: 0,
                            left: 0,
                            child: Image.asset("assets/drinks/Ellipse 2.png"),
                          ),
                          Image.asset(
                            drinks[index].image,
                            height: 735,
                            fit: BoxFit.contain,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),

          Positioned(
            bottom: 20,
            left: 0,
            right: 0,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(
                      sizes.length,
                      (index) => GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedIndex = index;
                          });
                        },
                        child: Column(
                          children: [
                            Container(
                              width: 55,
                              height: 55,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: selectedIndex == index
                                    ? Color.fromARGB(255, 179, 124, 104)
                                    : Colors.white,
                                border: Border.all(color: Colors.black87),
                              ),
                              child: Center(
                                child: index == 3
                                    ? Icon(
                                        Icons.arrow_forward_ios_rounded,
                                        size: 20,
                                        color: selectedIndex == index
                                            ? Colors.white
                                            : Colors.black54,
                                      )
                                    : Icon(
                                        Icons.local_cafe,
                                        size:
                                            sizes[index]["iconSize"] as double,
                                        color: selectedIndex == index
                                            ? Colors.white
                                            : Colors.black54,
                                      ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              sizes[index]["title"] as String,
                              style: const TextStyle(
                                color: Colors.black,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [ToggleWedget(), QuantityWedget()],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
