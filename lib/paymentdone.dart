import 'package:flutter/material.dart';
import 'package:rastaurantly/helper/colors.dart';

import 'package:rastaurantly/Table_booking_page.dart';
import 'package:rastaurantly/HotelViewer.dart';
import 'package:rastaurantly/paymentmethod.dart';



class paymentdone extends StatefulWidget {
  const paymentdone({super.key});

  @override
  State<paymentdone> createState() => _paymentdoneState();
}

class _paymentdoneState extends State<paymentdone> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor:MyColors.greenlight,
        title: const Text('Payment successfull',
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
