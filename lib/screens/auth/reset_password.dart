import 'package:flutter/material.dart';
import 'package:rastaurantly/helper/colors.dart';

class ResetPassword extends StatefulWidget {
  const ResetPassword({super.key});

  @override
  State<ResetPassword> createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: MyColors.light,
        body: SizedBox(
          width: MediaQuery.of(context).size.width,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Column(
                children: [
                  Image.asset(
                    "assets/images/icon_rounded.png",
                    height: 150.0,
                  ),
                  const SizedBox(
                    height: 20.0,
                  ),
                  const Text("Reset Your Password",
                      style: TextStyle(
                        fontSize: 30,
                        fontFamily: "SourceSans3",
                        fontWeight: FontWeight.bold,
                        color: MyColors.greenlight,
                      )),
                  const SizedBox(
                    height: 10.0,
                  ),
                  SizedBox(
                    width: MediaQuery.of(context).size.width - 60,
                    child: Card(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.0)),
                      shadowColor: MyColors.shadowBlack,
                      elevation: 20.0,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: const TextField(
                          textAlign: TextAlign.start,
                          style: TextStyle(
                              fontFamily: "SourceSans3",
                              fontWeight: FontWeight.w600,
                              color: MyColors.black),
                          decoration: InputDecoration(
                            hintText: "Email",
                          ),
                        ),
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
                          Navigator.pop(context);
                        },
                        style: ElevatedButton.styleFrom(
                            backgroundColor: MyColors.greenlight,
                            foregroundColor: Colors.black,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8.0))),
                        child: const Text(
                          "Submit",
                          style: TextStyle(
                            color: Colors.black,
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
                      Navigator.pop(context);
                    },
                    child: const Text(
                      "Cancel",
                      style: TextStyle(
                        color: MyColors.greenlight,
                        fontSize: 20.0,
                        fontFamily: "SourceSans3",
                        decoration: TextDecoration.underline,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              Container()
            ],
          ),
        ),
      ),
    );
  }
}
