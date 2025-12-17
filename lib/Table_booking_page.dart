import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:rastaurantly/helper/colors.dart';

import 'package:rastaurantly/booking_model.dart';
import 'package:rastaurantly/booking_history_page.dart';


import 'package:rastaurantly/screens/homescreen_tabs/rastaurant_list.dart';



class table_booking_page extends StatefulWidget {
  final String title;
  final String Image;
  final String price;
  table_booking_page({super.key,required this.title,required this.Image,required this.price});

  @override
  State<table_booking_page> createState() => _table_booking_pageState();
}
class _table_booking_pageState extends State<table_booking_page> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _guestsController = TextEditingController();
  DateTime _selectedDate = DateTime.now();
  TimeOfDay _selectedTime = TimeOfDay.now();

  // This list will hold all the bookings
  static List<Booking> _bookingHistory = [];

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );
    if (picked != null && picked != _selectedDate)
      setState(() {
        _selectedDate = picked;
      });
  }

  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
    );
    if (picked != null && picked != _selectedTime)
      setState(() {
        _selectedTime = picked;
      });
  }

  void _submitForm() {
    if (_formKey.currentState?.validate() ?? false) {
      final booking = Booking(
        name: _nameController.text,
        guests: int.parse(_guestsController.text),
        date: _selectedDate,
        time: _selectedTime,
      );

      setState(() {
        _bookingHistory.add(booking);
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Booking Confirmed!')),
      );
    }
  }

  void _viewBookingHistory() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => BookingHistoryPage(bookings: _bookingHistory),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor:MyColors.greenlight,
        title: const Text('Restrauntly !!',
            style: TextStyle(
              fontSize: 25,
              fontFamily: "SourceSans3",
              fontWeight: FontWeight.bold,
              color: MyColors.light,
            )),
      ),
        body:
        SingleChildScrollView(
          child: Column(
            children: [
              Container(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      Image.asset(widget.Image),
                      Text(widget.title,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 30),),
                    ]
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
          
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      TextFormField(
                        controller: _nameController,
                        decoration: InputDecoration(
                          labelText: 'Name',
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your name';
                          }
                          return null;
                        },
                      ),
                      TextFormField(
                        controller: _guestsController,
                        decoration: InputDecoration(
                          labelText: 'Number of Guests',
                        ),
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter the number of guests';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 16.0),
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: Text(
                              'Date: ${DateFormat('yyyy-MM-dd').format(_selectedDate)}',
                            ),
                          ),
                          ElevatedButton(
                            onPressed: () => _selectDate(context),
                            child: Text('Select Date'),
                          ),
                        ],
                      ),
                      SizedBox(height: 16.0),
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: Text(
                              'Time: ${_selectedTime.format(context)}',
                            ),
                          ),
                          ElevatedButton(
                            onPressed: () => _selectTime(context),
                            child: Text('Select Time'),
                          ),
                        ],
                      ),
                      SizedBox(height: 16.0),
                      Center(
                        child: ElevatedButton(
                          onPressed: _submitForm,
                          child: Text('Book Table'),
                        ),
                      ),
                      SizedBox(height: 16.0),
                      Center(
                        child: ElevatedButton(
                          onPressed: _viewBookingHistory,
                          child: Text('View Booking History'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),



  //////////////////////////////////////////////////////////////
  // Future<void> _selectDate(BuildContext context) async {
  //   final DateTime? picked = await showDatePicker(
  //       context: context,
  //       initialDate: selectedDate,
  //       firstDate: DateTime(2015, 8),
  //       lastDate: DateTime(2101));
  //   if (picked != null && picked != selectedDate) {
  //     setState(() {
  //       selectedDate = picked;
  //     });
  //   }
  // }
  //
  // @override
  // Widget build(BuildContext context) {
  //   final double width = MediaQuery.of(context).size.width;
  //   return Scaffold(
  //     appBar: AppBar(
  //       backgroundColor:MyColors.greenlight,
  //       title: const Text('Choose a Table ',
  //           style: TextStyle(
  //             fontSize: 25,
  //             fontFamily: "SourceSans3",
  //             fontWeight: FontWeight.bold,
  //             color: MyColors.light,
  //           )),
  //     ),
  //     body: Padding(
  //       padding: const EdgeInsets.all(8.0),
  //       child: Container(
  //         child: Column(
  //           crossAxisAlignment: CrossAxisAlignment.center,
  //           children: <Widget>[
  //             Image.asset(widget.Image),
  //             Text(widget.title,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 30),),
  //             Center(child: Text("${selectedDate.toLocal()}".split(' ')[0])),
  //             const SizedBox(height: 20.0,),
  //             GestureDetector(
  //               onTap: () => _selectDate(context),
  //               child: Container(
  //                 width: double.maxFinite,
  //                   height: 60,
  //                   child: Center(child: const Text('Select date')),
  //                   decoration: BoxDecoration(
  //                     color: Colors.green,
  //                     borderRadius: BorderRadius.all(Radius.circular(16))
  //                   ),
  //               ),
  //             ),
  //             Padding(
  //               padding: const EdgeInsets.only(top: 10),
  //               child: Container(
  //                 height: 200,
  //                 decoration: BoxDecoration(
  //                   //color: Colors.grey,
  //                     borderRadius: BorderRadius.all(Radius.circular(16)),
  //                     border: Border.all(color: Colors.black)
  //                 ),
  //                 child: SizedBox(
  //                   height: 280,
  //                   child: Column(
  //                     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  //                     children: [
  //                       //a-x
  //                       Row(
  //                         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  //                         children: [
  //                           GestureDetector(
  //                             child: Container(
  //                               width: width / 2.4,
  //                               height: 80,
  //                               child: Center(child: Text('A-X',style: TextStyle(fontSize: 20),)),
  //                               decoration: BoxDecoration(
  //                                   borderRadius: BorderRadius.all(Radius.circular(16)),
  //                                   color: Colors.green
  //                               ),
  //                             ),
  //                             onTap: (){
  //                               showModalBottomSheet(context: context, builder: (BuildContext context){
  //                                 return SizedBox(
  //                                   height: 200,
  //                                   child: Row(
  //                                     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  //                                     children: [
  //                                       GestureDetector(
  //                                         child: Container(
  //                                           child: Icon(Icons.chair_outlined),
  //                                           height: 40,
  //                                           width: width / 4,
  //                                           decoration: BoxDecoration(
  //                                             borderRadius: BorderRadius.all(Radius.circular(16)),
  //                                             border: Border.all(color: Colors.black),
  //                                             color: Colors.green
  //                                           ),
  //                                         ),
  //                                         onTap: (){
  //                                           Icon(Icons.chair);
  //                                         },
  //                                       ),
  //                                       Container(
  //                                         child: Icon(Icons.chair),
  //                                       ),
  //                                       Container(
  //                                         child: Icon(Icons.chair),
  //                                       ),
  //                                     ],
  //                                   ),
  //                                 );
  //                               });
  //                             },
  //                           ),
  //
  //                           //b-x
  //                           Container(
  //                             width: width / 2.4,
  //                             height: 80,
  //                             child: Padding(
  //                                 padding: const EdgeInsets.all(8.0),
  //                                 child: Center(child: Text('B-X',style: TextStyle(fontSize: 20),)),
  //                             ),
  //                             decoration: BoxDecoration(
  //                                 borderRadius: BorderRadius.all(Radius.circular(16)),
  //                                 color: Colors.grey
  //                             ),
  //                           ),
  //                         ],
  //                       ),
  //
  //                       //c-x
  //                       Row(
  //                         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  //                         children: [
  //                           Container(
  //                             width: width / 2.4,
  //                             height: 80,
  //                             child: Center(child: Text('C-X',style: TextStyle(fontSize: 20),)),
  //                             decoration: BoxDecoration(
  //                                 borderRadius: BorderRadius.all(Radius.circular(16)),
  //                                 color: Colors.grey
  //                             ),
  //                           ),
  //
  //                           //d-x
  //                           Container(
  //                             width: width / 2.4,
  //                             height: 80,
  //                             child:  Center(child: Text('D-X',style: TextStyle(fontSize: 20),)),
  //                             decoration: BoxDecoration(
  //                                 borderRadius: BorderRadius.all(Radius.circular(16)),
  //                                 color: Colors.green
  //                             ),
  //                           ),
  //                         ],
  //                       ),
  //                     ],
  //                   ),
  //                 ),
  //               ),
  //             ),
  //             Padding(
  //               padding: const EdgeInsets.all(8.0),
  //                child:
  //
  //                Column(
  //                  children: [
  //                    SizedBox(
  //                      width: 150.0,
  //                      height: 50,
  //                      child: ElevatedButton(
  //                          onPressed: () {
  //                            Navigator.push(
  //                              context,
  //                              MaterialPageRoute(
  //                                builder: (context) =>
  //                                const paymentmethod(),
  //                              ),
  //                            );
  //                          },
  //                          style: ElevatedButton.styleFrom(
  //                              backgroundColor: MyColors.greenlight,
  //                              foregroundColor: MyColors.greenlight,
  //                              shape: RoundedRectangleBorder(
  //                                  borderRadius:
  //                                  BorderRadius.circular(8.0))),
  //                          child: const Text(
  //                            "Payment",
  //                            style: TextStyle(
  //                              color: MyColors.dark,
  //                              fontSize: 20.0,
  //                              fontFamily: "SourceSans3",
  //                              fontWeight: FontWeight.bold,
  //                            ),
  //                          )),
  //                    ),
  //                    const SizedBox(
  //                      height: 15.0,
  //                    ),
  //                    InkWell(
  //                      onTap: () {
  //                        Navigator.push(
  //                            context,
  //                            MaterialPageRoute(
  //                              builder: (context) =>
  //                              const paymentmethod(),
  //                            ));
  //                      },
  //                      child: const Row(
  //                        mainAxisAlignment: MainAxisAlignment.center,
  //                        children: [
  //
  //                        ],
  //                      ),
  //                    ),
  //                  ],
  //                ),
  //               // Column(
  //               //   children: [
  //               //     Row(
  //               //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //               //       children: [
  //               //         OutlinedButton(onPressed: (){}, child: Text('Buy'),style: ButtonStyle(),),
  //               //         Text(widget.price)],
  //               //     ),
  //               //   ],
  //               // ),
  //             )
  //           ],
  //         ),
  //       ),
  //     ),
    );
  }
}
