import 'package:flutter/material.dart';

class table_booking_page extends StatefulWidget {
  final String title;
  final String Image;
  final String price;
  table_booking_page({super.key,required this.title,required this.Image,required this.price});

  @override
  State<table_booking_page> createState() => _table_booking_pageState();
}


class _table_booking_pageState extends State<table_booking_page> {
  DateTime selectedDate = DateTime.now();

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: selectedDate,
        firstDate: DateTime(2015, 8),
        lastDate: DateTime(2101));
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Text('chose Table'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Image.asset(widget.Image),
              Text(widget.title,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 30),),
              Center(child: Text("${selectedDate.toLocal()}".split(' ')[0])),
              const SizedBox(height: 20.0,),
              GestureDetector(
                onTap: () => _selectDate(context),
                child: Container(
                  width: double.maxFinite,
                    height: 60,
                    child: Center(child: const Text('Select date')),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.all(Radius.circular(16))
                    ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Container(
                  height: 200,
                  decoration: BoxDecoration(
                    //color: Colors.grey,
                      borderRadius: BorderRadius.all(Radius.circular(16)),
                      border: Border.all(color: Colors.black)
                  ),
                  child: SizedBox(
                    height: 280,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        //a-x
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            GestureDetector(
                              child: Container(
                                width: width / 2.4,
                                height: 80,
                                child: Center(child: Text('A-X',style: TextStyle(fontSize: 20),)),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.all(Radius.circular(16)),
                                    color: Colors.green
                                ),
                              ),
                              onTap: (){
                                showModalBottomSheet(context: context, builder: (BuildContext context){
                                  return SizedBox(
                                    height: 200,
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                      children: [
                                        GestureDetector(
                                          child: Container(
                                            child: Icon(Icons.chair_outlined),
                                            height: 40,
                                            width: width / 4,
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.all(Radius.circular(16)),
                                              border: Border.all(color: Colors.black),
                                              color: Colors.green
                                            ),
                                          ),
                                          onTap: (){
                                            Icon(Icons.chair);
                                          },
                                        ),
                                        Container(
                                          child: Icon(Icons.chair),
                                        ),
                                        Container(
                                          child: Icon(Icons.chair),
                                        ),
                                      ],
                                    ),
                                  );
                                });
                              },
                            ),

                            //b-x
                            Container(
                              width: width / 2.4,
                              height: 80,
                              child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Center(child: Text('B-X',style: TextStyle(fontSize: 20),)),
                              ),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.all(Radius.circular(16)),
                                  color: Colors.grey
                              ),
                            ),
                          ],
                        ),

                        //c-x
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Container(
                              width: width / 2.4,
                              height: 80,
                              child: Center(child: Text('C-X',style: TextStyle(fontSize: 20),)),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.all(Radius.circular(16)),
                                  color: Colors.grey
                              ),
                            ),

                            //d-x
                            Container(
                              width: width / 2.4,
                              height: 80,
                              child:  Center(child: Text('D-X',style: TextStyle(fontSize: 20),)),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.all(Radius.circular(16)),
                                  color: Colors.green
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    OutlinedButton(onPressed: (){}, child: Text('Buy'),style: ButtonStyle(),),
                    Text(widget.price)],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
