import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sagar_project/AppRoute.dart';
import 'package:sagar_project/Custom/customButton.dart';
import 'package:sagar_project/Home_screen/details.dart';

class ChooseLocation extends StatefulWidget {
  const ChooseLocation({super.key});

  @override
  State<ChooseLocation> createState() => _ChooseLocationState();
}

class _ChooseLocationState extends State<ChooseLocation> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     appBar: AppBar(
       centerTitle: true,
       title: Text("Choose Location",style: TextStyle(fontWeight: FontWeight.bold,fontSize:16 ),),
     ),
      body:Padding(

        padding:EdgeInsets.symmetric(horizontal: 10,),
        child: Column(
          children: [
            Row(
              children: [
                Icon(Icons.my_location,size: 15,color: Colors.green,),
                SizedBox(width: 5,),
                Text("Pick up location",style: TextStyle(color: Colors.grey),)
              ],
            ),
            SizedBox(height: 20,),
            Row(
              children: [
                Icon(Icons.location_on),
                SizedBox(width: 15,),
                Text("Destination"),
                

              ],
            ),
            SizedBox(height: 15,),

            Align(
                alignment: Alignment.topLeft,
                child: Text("Mangunsari Park, Purwokerto City",style: TextStyle(fontWeight: FontWeight.bold),)),



            SizedBox(height: 15,),
            Container(
              child: Image.asset('assets/image/image23.png'),
            ),
            SizedBox(height: 20,),


            Custombutton(
              onTap: (){
                Get.toNamed(AppRoute.details);
              },
              height: 44,
              width: 338,
              text:" Confirm Location",
              color: Colors.green,
              borderRadius: BorderRadius.circular(8),
            ),
          ],
        ),
      ),
    );
  }
}
