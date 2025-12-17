import 'package:flutter/material.dart';
import 'package:rastaurantly/helper/colors.dart';
import 'package:rastaurantly/model/rastaurants.dart';

class RastaurantsScreen extends StatefulWidget {
  final bool isBackScreenAvailable;

  const RastaurantsScreen({this.isBackScreenAvailable = false, super.key});

  @override
  State<RastaurantsScreen> createState() => _ShopByCategoriesScreenState();
}

class _ShopByCategoriesScreenState extends State<RastaurantsScreen> {
  List<Rastaurants> rastaurantsList = [
    Rastaurants(name: "Vegetable", image: "assets/images/vegetable.png"),
    Rastaurants(name: "Fruits", image: "assets/images/fruits.png"),
    Rastaurants(name: "Bakery", image: "assets/images/bakery.png"),
    Rastaurants(name: "Atta & maida", image: "assets/images/attaandmainda.png"),
    Rastaurants(name: "Beverages", image: "assets/images/beverages.png"),
    Rastaurants(name: "Snacks", image: "assets/images/snacks.png"),
    Rastaurants(name: "Baby Care", image: "assets/images/baby_care.png"),
    Rastaurants(name: "Personal Care", image: "assets/images/personal_care.png"),
    Rastaurants(
        name: "House Cleaning", image: "assets/images/house_cleaning.png"),
    Rastaurants(name: "Dal & Pulses", image: "assets/images/dalandpulses.png"),
    Rastaurants(
        name: "Noodles & Pasta", image: "assets/images/noodlesandpasta.png"),
    Rastaurants(
        name: "Mask & Sanitisers",
        image: "assets/images/maskandsanitisers.png"),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: MyColors.black,
        body: LayoutBuilder(
          builder: (context, constraints) {
            return ListView(
              physics: const BouncingScrollPhysics(),
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16.0, vertical: 20.0),
                  child: SizedBox(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        widget.isBackScreenAvailable?InkWell(
                            onTap: () {
                              Navigator.pop(context);
                            },
                            child:
                            const Icon(Icons.arrow_back_ios_new_sharp)):Container(width: 30.0,),
                        const Text("Shop By Categories",
                            style: TextStyle(
                                fontSize: 20.0,
                                fontFamily: "SourceSans3",
                                fontWeight: FontWeight.bold,
                                color: MyColors.black)),
                        Container(
                          decoration: BoxDecoration(
                              color: MyColors.greenlight,
                              boxShadow: const [
                                BoxShadow(
                                    offset: Offset(0, 5),
                                    blurRadius: 5.0,
                                    color: MyColors.greenlightShadow)
                              ],
                              borderRadius: BorderRadius.circular(15.0)),
                          child: Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Image.asset(
                                "assets/images/ic_search.png",
                                height: 25.0),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: widget.isBackScreenAvailable?constraints.maxHeight - 95:constraints.maxHeight - 95 - 90,
                  child: GridView.count(
                    physics: const BouncingScrollPhysics(),
                    crossAxisCount: 2,
                    childAspectRatio: (0.9 / 1),
                    children: rastaurantsList.map<Widget>((e) {
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Image.asset(
                            e.image,
                            height: 170.0,
                          ),
                          Text(
                            e.name,
                            style: const TextStyle(
                                color: MyColors.black,
                                fontFamily: "SourceSans3",
                                fontSize: 15.0,
                                fontWeight: FontWeight.w600),
                          ),
                          Container()
                        ],
                      );
                    }).toList(),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
