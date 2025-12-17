import 'package:flutter/material.dart';
import 'package:rastaurantly/bottom_nav_bar.dart';
import 'package:rastaurantly/screens/auth/new_account.dart';
import 'package:rastaurantly/screens/auth/reset_password.dart';

import '../../helper/colors.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final formKey =GlobalKey<FormState>();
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
                          const Text("Login",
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
                            width: MediaQuery.of(context).size.width - 50,
                            child: Form(
                              key: formKey,
                              child: Column(
                                children: [
                                  Card(
                                    shadowColor: MyColors.greenlight,
                                    elevation: 20.0,
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                        BorderRadius.circular(10.0)),
                                    child:
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: TextFormField(
                                        validator: (value) {
                                          if(value!.isEmpty){
                                            return "Enter E-mail ID";
                                          }
                                          return null;
                                        },
                                        textAlign: TextAlign.start,
                                        style: const TextStyle(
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
                                    height: 10.0,
                                  ),
                                  Card(
                                    shadowColor: MyColors.greenlight,
                                    elevation: 20.0,
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                        BorderRadius.circular(12.0)),
                                    child:  Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: TextFormField(
                                        validator: (value) {
                                          if(value!.isEmpty){
                                            return "Enter Password";
                                          }
                                          return null;
                                        },
                                        textAlign: TextAlign.start,
                                        style: const TextStyle(
                                            fontFamily: "SourceSans3",
                                            fontWeight: FontWeight.w600,
                                            color:MyColors.dark),
                                        decoration: const InputDecoration(
                                            hintText: "Password",
                                            suffixIcon: Icon(
                                                Icons.visibility_off_outlined)),
                                      ),
                                    ),
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      InkWell(
                                        onTap: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                              const ResetPassword(),
                                            ),
                                          );
                                        },
                                        child: const Text(
                                          "Forget Password?  ",
                                          style: TextStyle(
                                            color:MyColors.greenlight,
                                            fontFamily: "SourceSans3",
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 30.0,
                          ),
                          SizedBox(
                            width: 150.0,
                            height: 50,
                            child: ElevatedButton(
                                onPressed: () {
                                  if(formKey.currentState!.validate()){
                                    Navigator.of(context).push(MaterialPageRoute(builder: (context)=> bottomnavbar()));
                                  }
                                },
                                style: ElevatedButton.styleFrom(
                                    backgroundColor:MyColors.greenlight,
                                    foregroundColor:MyColors.greenlight,
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                        BorderRadius.circular(8.0))),
                                child: const Text(
                                  "Login",
                                  style: TextStyle(
                                    color: MyColors.dark,
                                    fontSize: 20.0,
                                    fontFamily: "SourceSans3",
                                    fontWeight: FontWeight.bold,
                                  ),
                                )),
                          ),
                          const SizedBox(
                            height: 30.0,
                          ),
                          const Text(
                            "Or Continue With",
                            style: TextStyle(
                              color: MyColors.greenlight,
                              fontFamily: "SourceSans3",
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 15.0),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                height: 45.0,
                                width: 45.0,
                                decoration: BoxDecoration(
                                    color: MyColors.greenlight,
                                    border:
                                    Border.all(color: MyColors.greenlight),
                                    borderRadius: BorderRadius.circular(10.0)),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child:
                                  Image.asset("assets/images/facebook.png"),
                                ),
                              ),
                              const SizedBox(
                                width: 40.0,
                              ),
                              Container(
                                height: 45.0,
                                width: 45.0,
                                decoration: BoxDecoration(
                                    color: MyColors.greenlight,
                                    border:
                                    Border.all(color:MyColors.greenlight),
                                    borderRadius: BorderRadius.circular(10.0)),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child:
                                  Image.asset("assets/images/google.png"),
                                ),
                              )
                            ],
                          ),
                          const SizedBox(
                            height: 30.0,
                          ),
                          InkWell(
                            onTap: () {
                              Navigator.pushAndRemoveUntil(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const NewAccount(),
                                  ),
                                      (route) => false);
                            },
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "Don't Have an account? ",
                                  style: TextStyle(
                                    color:MyColors.greenlight,
                                    fontFamily: "SourceSans3",
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Text(
                                  "Create",
                                  style: TextStyle(
                                    color:MyColors.greenlight,
                                    fontFamily: "SourceSans3",
                                    decoration: TextDecoration.underline,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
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
