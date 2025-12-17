import 'package:flutter/material.dart';
import 'package:rastaurantly/helper/colors.dart';

class templist extends StatefulWidget {
  const templist({super.key});

  @override
  State<templist> createState() => _templistState();
}

class _templistState extends State<templist> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
      Center(
        child: SizedBox(
          child: Container(
            height: 200,
            width: 340,
            color: MyColors.greenlight,
              child: SizedBox(
                child: Container(
                  height: 100,
                  width: 340,
                  color: MyColors.light,
                  child:
                  const Text("hotel 1",textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                        fontFamily: "SourceSans3",
                        fontWeight: FontWeight.bold,
                        color: MyColors.dark,
                      )),
                          ),
              ),
          ),
        ),
      ),
    );
  }
}
