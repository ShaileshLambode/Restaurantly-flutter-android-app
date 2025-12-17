import 'package:flutter/material.dart';
import 'package:rastaurantly/bottom_nav_bar.dart';
import 'package:rastaurantly/helper/colors.dart';
import 'package:rastaurantly/screens/auth/login.dart';

import 'package:rastaurantly/templist.dart';

class ProfileScreen extends StatefulWidget {

  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Container(
        color: MyColors.light,
        child: Stack(
          children: [
            Positioned(
                bottom: 0.0,
                left: 0.0,
                right: 0.0,
                child: Opacity(
                    opacity: 0.1,
                    child: Image.asset("assets/images/bg_bottom.png"))),
            Scaffold(
              backgroundColor: Colors.transparent,
              body: Stack(
                children: [

                  SizedBox(
                    width: MediaQuery.of(context).size.width,
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          const SizedBox(
                            height: 30.0,
                          ),
                          Image.asset(
                            "assets/images/icon_rounded.png",
                            height: 150.0,
                          ),
                          const SizedBox(
                            height: 20.0,
                          ),
                          const Text("Edit Profile",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 30,
                                fontFamily: "SourceSans3",
                                fontWeight: FontWeight.bold,
                                color: MyColors.greenlight,
                              )),
                          const SizedBox(
                            height: 20.0,
                          ),
                          SizedBox(
                            width: MediaQuery.of(context).size.width - 60,
                            child: Column(
                              children: [
                                Card(
                                  shape: RoundedRectangleBorder(
                                      borderRadius:
                                      BorderRadius.circular(12.0)),
                                  shadowColor: MyColors.greenlight,
                                  elevation: 20.0,
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: const TextField(
                                      textAlign: TextAlign.start,
                                      style: TextStyle(
                                          fontFamily: "SourceSans3",
                                          fontWeight: FontWeight.w600,
                                          color: MyColors.dark),
                                      decoration: InputDecoration(
                                        hintText: "Username",
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  height: 8.0,
                                ),
                                Card(
                                  shape: RoundedRectangleBorder(
                                      borderRadius:
                                      BorderRadius.circular(12.0)),
                                  shadowColor: MyColors.greenlight,
                                  elevation: 20.0,
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: const TextField(
                                      textAlign: TextAlign.start,
                                      style: TextStyle(
                                          fontFamily: "SourceSans3",
                                          fontWeight: FontWeight.w600,
                                          color: MyColors.dark),
                                      decoration: InputDecoration(
                                        hintText: "Email",
                                      ),
                                    ),
                                  ),
                                ),

                                const SizedBox(
                                  height: 8.0,
                                ),
                                Card(
                                  shape: RoundedRectangleBorder(
                                      borderRadius:
                                      BorderRadius.circular(12.0)),
                                  shadowColor: MyColors.greenlight,
                                  elevation: 20.0,
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: const TextField(
                                      textAlign: TextAlign.start,
                                      style: TextStyle(
                                          fontFamily: "SourceSans3",
                                          fontWeight: FontWeight.w600,
                                          color: MyColors.dark),
                                      decoration: InputDecoration(
                                          hintText: "Current Password",
                                          suffixIcon: Icon(
                                              Icons.visibility_off_outlined)),
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  height: 8.0,
                                ),
                                Card(
                                  shape: RoundedRectangleBorder(
                                      borderRadius:
                                      BorderRadius.circular(12.0)),
                                  shadowColor: MyColors.greenlight,
                                  elevation: 20.0,
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child:const TextField(
                                      textAlign: TextAlign.start,
                                      style: TextStyle(
                                          fontFamily: "SourceSans3",
                                          fontWeight: FontWeight.w600,
                                          color: MyColors.dark),
                                      decoration: InputDecoration(
                                          hintText: "New Password",
                                          suffixIcon: Icon(
                                              Icons.visibility_off_outlined)),
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  height: 8.0,
                                ),

                              ],
                            ),
                          ),
                          const SizedBox(
                            height: 30.0,
                          ),
                          Column(
                            children: [
                              SizedBox(
                                width: 150.0,
                                height: 50,
                                child: ElevatedButton(
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                          const LoginScreen()
                                          //const templist(),
                                        ),
                                      );
                                    },
                                    style: ElevatedButton.styleFrom(
                                        backgroundColor: MyColors.greenlight,
                                        foregroundColor: MyColors.greenlight,
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                            BorderRadius.circular(8.0))),
                                    child: const Text(
                                      "Update",
                                      style: TextStyle(
                                        color: MyColors.dark,
                                        fontSize: 20.0,
                                        fontFamily: "SourceSans3",
                                        fontWeight: FontWeight.bold,
                                      ),
                                    )),
                              ),
                              const SizedBox(
                                height: 15.0,
                              ),
                              InkWell(
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                        const LoginScreen(),
                                      ));
                                },
                                child: const Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [

                                  ],
                                ),
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              SizedBox(
                                width: 150.0,
                                height: 50,
                                child: ElevatedButton(
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                          const LoginScreen(),
                                        ),
                                      );
                                    },
                                    style: ElevatedButton.styleFrom(
                                        backgroundColor: MyColors.greenlight,
                                        foregroundColor: MyColors.greenlight,
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                            BorderRadius.circular(8.0))),
                                    child: const Text(
                                      "Log Out",
                                      style: TextStyle(
                                        color: MyColors.dark,
                                        fontSize: 20.0,
                                        fontFamily: "SourceSans3",
                                        fontWeight: FontWeight.bold,
                                      ),
                                    )),
                              ),
                              const SizedBox(
                                height: 15.0,
                              ),
                              InkWell(
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                        const LoginScreen(),
                                      ));
                                },
                                child: const Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [

                                  ],
                                ),
                              ),
                            ],
                          ),

                        ],
                      ),

                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
