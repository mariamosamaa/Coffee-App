class Drinkmodel {
  final String image;
  final String name;
  final String des;
  final double price;

  Drinkmodel({
    required this.image,
    required this.des,
    required this.name,
    required this.price,
  });

  static List<Drinkmodel> drinks = [
    Drinkmodel(
      image: "assets/drinks/Banana.png",
      des: "Creamy banana delight",
      name: "Banana Shike",
      price: 200.0,
    ),
    Drinkmodel(
      image: "assets/drinks/Brownie Island.png",
      des: "Rich fudgy brownie",
      name: "Brownie Island",
      price: 250.0,
    ),
    Drinkmodel(
      image: "assets/drinks/carmel.png",
      des: "Sweet buttery caramel",
      name: "Carmel",
      price: 250.0,
    ),
    Drinkmodel(
      image: "assets/drinks/Chocolate.png",
      des: "Smooth chocolate indulgence",
      name: "Chocolate",
      price: 200.0,
    ),
    Drinkmodel(
      image: "assets/drinks/Peanut Butter.png",
      des: "Creamy roasted peanuts",
      name: "Peanut Butter",
      price: 220.0,
    ),
    Drinkmodel(
      image: "assets/drinks/Salted Caramel.png",
      des: "Sweet salty balance",
      name: "Salted Caramel",
      price: 250.0,
    ),
    Drinkmodel(
      image: "assets/drinks/Strawberry.png",
      des: "Fresh fruity sweetness",
      name: "Strawberry",
      price: 200.0,
    ),
  ];
}
