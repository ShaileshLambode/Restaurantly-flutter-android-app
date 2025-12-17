import 'package:flutter/material.dart';
import 'package:rastaurantly/Table_booking_page.dart';
import 'package:rastaurantly/booking_history_page.dart';
import 'package:rastaurantly/helper/colors.dart';
import 'package:rastaurantly/screens/homescreen_tabs/home_screen.dart';
import 'package:rastaurantly/screens/homescreen_tabs/profile_screen.dart';
import 'package:rastaurantly/screens/homescreen_tabs/rastaurant_list.dart';

import 'booking_history_page.dart';

import 'booking_model.dart';  // Import the booking model


class bottomnavbar extends StatefulWidget {
  static List<Booking> _bookingHistory = [];

  const bottomnavbar({super.key});

  @override

  State<bottomnavbar> createState() => _bottomnavbarState();
}

class _bottomnavbarState extends State<bottomnavbar> {
  int selectedPageIndex = 0;

  static BoxDecoration myCustomBoxDecoration(
      int selected, int selectedPageIndex) {
    return selectedPageIndex == selected
        ? BoxDecoration(
        color: MyColors.greenlight,
        borderRadius: BorderRadius.circular(15.0))
        : const BoxDecoration();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const [
            HomeScreen(),
            ProfileScreen(),
          ][selectedPageIndex],
          Positioned(
            bottom: 0.0,
            left: 0.0,
            right: 0.0,
            child: Container(
                color: Colors.transparent,
                child: Padding(
                    padding: const EdgeInsets.only(
                        bottom: 14.0, left: 8.0, right: 8.0),
                    child: Container(
                        decoration: BoxDecoration(
                            color: MyColors.black,
                            boxShadow: const [
                              BoxShadow(
                                  blurRadius: 20.0,
                                  offset: Offset(0, 0),
                                  color: MyColors.greenlightShadow)
                            ],
                            borderRadius: BorderRadius.circular(15.0)),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              InkWell(
                                onTap: () {
                                  setState(() {
                                    selectedPageIndex = 0;
                                  });
                                },
                                child: Column(
                                  children: [
                                    Container(
                                      height: 35.0,
                                      width: 55.0,
                                      decoration: myCustomBoxDecoration(
                                          0, selectedPageIndex),
                                      child: Center(
                                        child: Icon(
                                          Icons.home,
                                          color: MyColors.light,
                                        )
                                      ),
                                    ),
                                    const Text(
                                      "Home",
                                      style: TextStyle(
                                          fontFamily: "SourceSans3",
                                          color: MyColors.greenlight,
                                          fontWeight: FontWeight.w600),
                                    ),
                                  ],
                                ),
                              ),
                              InkWell(
                                // onTap: () {
                                //   Navigator.pushAndRemoveUntil(
                                //       context,
                                //       MaterialPageRoute(
                                //         builder: (context) =>
                                //             const ProfileScreen(),
                                //       ),
                                //       (route) => false);
                                // },
                                onTap: () {
                                  setState(() {
                                    selectedPageIndex = 1;
                                  });
                                },
                                child: Column(
                                  children: [
                                    Container(
                                      height: 35.0,
                                      width: 55.0,
                                      decoration: myCustomBoxDecoration(
                                          2, selectedPageIndex),
                                      child: Center(
                                        child: Icon(
                                          Icons.person,
                                          color: MyColors.light,
                                        )
                                      ),
                                    ),
                                    const Text(
                                      "Profile",
                                      style: TextStyle(
                                          fontFamily: "SourceSans3",
                                          color: MyColors.greenlight,
                                          fontWeight: FontWeight.w600),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        )))),
          ),
        ],
      ),
    );
  }
}
