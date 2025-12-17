import 'package:flutter/material.dart';
import 'package:rastaurantly/bottom_nav_bar.dart';
import 'package:rastaurantly/helper/colors.dart';
import 'package:rastaurantly/screens/auth/login.dart';

class NewAccount extends StatefulWidget {
  const NewAccount({super.key});

  @override
  State<NewAccount> createState() => _NewAccountState();
}

class _NewAccountState extends State<NewAccount> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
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
                          const Text("Create New Account",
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
                                          hintText: "Password",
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
                                          hintText: "Confirm Password",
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
                                          const bottomnavbar(),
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
                                      "Create",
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
                                    Text(
                                      "Already Have an account?",
                                      style: TextStyle(
                                        color: MyColors.greenlight,
                                        fontFamily: "SourceSans3",
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    Text(
                                      "Login",
                                      style: TextStyle(
                                        color:MyColors.greenlight,
                                        fontFamily: "SourceSans3",
                                        decoration: TextDecoration.underline,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          )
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
