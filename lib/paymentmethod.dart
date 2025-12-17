import 'package:flutter/material.dart';
import 'package:rastaurantly/helper/colors.dart';

import 'package:rastaurantly/Table_booking_page.dart';
import 'package:rastaurantly/HotelViewer.dart';
import 'package:rastaurantly/paymentdone.dart';


class paymentmethod extends StatefulWidget {
  const paymentmethod({super.key});

  @override
  State<paymentmethod> createState() => _paymentmethodState();
}

class _paymentmethodState extends State<paymentmethod> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        backgroundColor:MyColors.greenlight,
        title: const Text('Payment Method',
            style: TextStyle(
              fontSize: 25,
              fontFamily: "SourceSans3",
              fontWeight: FontWeight.bold,
              color: MyColors.light,
            )),
      ),

    );
  }
}
