import 'package:flutter/material.dart';
import 'package:rastaurantly/helper/colors.dart';
import 'package:rastaurantly/Table_booking_page.dart';
import 'package:rastaurantly/HotelViewer.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  List<String> title = ['title1','title2','title3','title4','tilte5'];
  List<String> Images = ['assets/restrauntimage/set_image.jpg','assets/restrauntimage/set_image.jpg','assets/restrauntimage/set_image.jpg','assets/restrauntimage/set_image.jpg','assets/restrauntimage/set_image.jpg'];
  List<String> price = ['1200','1500','800','900','2000'];
  List<String> address = ['addr1','addr2','addr3','addr4','addr5'];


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

    body: Padding(
      padding: const EdgeInsets.all(8.0),
      child: ListView.builder(
          itemCount: 5,
          itemBuilder: (BuildContext context, int index) {
            return GestureDetector(
              child: Hotelviewer(
                title: title[index],
                imageAddress: Images[index],
                price: price[index],
                address: address[index],
                bgcolor: Colors.green,
              ),
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=>table_booking_page(title: title[index], Image: Images[index],price: price[index],)));
              },
            );
          }),
    ),
      //
      // child: SizedBox(
      // width: 150.0,
      // height: 50,
      // child: ElevatedButton(
      //     onPressed: () {
      //       Navigator.push(
      //         context,
      //         MaterialPageRoute(
      //           builder: (context) =>
      //           const home_page(),
      //         ),
      //       );
      //     },
      //     style: ElevatedButton.styleFrom(
      //         backgroundColor: MyColors.greenlight,
      //         foregroundColor: MyColors.greenlight,
      //         shape: RoundedRectangleBorder(
      //             borderRadius:
      //             BorderRadius.circular(8.0))),
      //     child: const Text(
      //       "Log Out",
      //       style: TextStyle(
      //         color: MyColors.dark,
      //         fontSize: 20.0,
      //         fontFamily: "SourceSans3",
      //         fontWeight: FontWeight.bold,
      //       ),
      //     )),
      // ),


  );

  }
}
