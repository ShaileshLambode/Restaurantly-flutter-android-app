import 'package:flutter/material.dart';
import 'package:rastaurantly/helper/colors.dart';

class tempfile extends StatefulWidget {
  final String title;
  final String Image;
  final String price;
  const tempfile({super.key,required this.title,required this.Image,required this.price});

  @override
  State<tempfile> createState() => _tempfileState();
}

class _tempfileState extends State<tempfile> {
  @override
  Widget build(BuildContext context) {
    return Container(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Image.asset(widget.Image),
            Text(widget.title,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 30),),
            ]
      ),
    );
  }
}
