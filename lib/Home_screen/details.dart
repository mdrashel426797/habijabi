import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sagar_project/AppRoute.dart';
import 'package:sagar_project/Custom/customButton.dart';

class Details extends StatefulWidget {
  const Details({super.key});

  @override
  State<Details> createState() => _DetailsState();
}

class _DetailsState extends State<Details> {

  RangeValues currentRange = const RangeValues(2, 7);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text("Parcel Details")),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Column(
              //   crossAxisAlignment: CrossAxisAlignment.start,
              //   children: [
              //     Text("Confirm New Password",style: TextStyle(
              //       fontSize: 15,
              //       fontWeight: FontWeight.bold,
              //     ),
              //     ),
              //     SizedBox(height: 10,),
              //     TextFormField(
              //       decoration: InputDecoration(
              //         hintText: "Re-enter your new password",
              //         border: OutlineInputBorder(),
              //       ),
              //     ),
              //   ],
              // ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Receivers Name",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    decoration: InputDecoration(
                      hintText: "Enter Receivers name",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Contact Number",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    decoration: InputDecoration(
                      hintText: "Enter contact Number",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Additional Instruction",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    decoration: InputDecoration(
                      hintText: "Giver Additional Instruction ",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
          
              /// logic acee akta bottom sit
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Parcel Type",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    decoration: InputDecoration(
                      suffixIcon: Icon(Icons.arrow_downward),
                      border: OutlineInputBorder(),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),

              ///<<<<<<<<<<parcel value>>>>>>>
          
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Parcel Value",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    decoration: InputDecoration(
                      hintText: "Give product value amount",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 10),

              // <<<<<<<<<<<<thsi is rangeslider>>>>>>>>>>

              RangeSlider(
                values: currentRange,
                min: 0,
                max: 10,
                divisions: 10, // 0 থেকে 10 পর্যন্ত ভাগ
                activeColor: Colors.red,
                inactiveColor: Colors.greenAccent.shade100,
                labels: RangeLabels(
                  currentRange.start.toStringAsFixed(1),
                  currentRange.end.toStringAsFixed(1),
                ),
                onChanged: (RangeValues newRange) {
                  setState(() {
                    currentRange = newRange;
                  });
                },
              ),

              const SizedBox(height: 10),

              // 🧾 Show selected range dynamically
              Text(
                "Selected Range: ${currentRange.start.toStringAsFixed(1)} - ${currentRange.end.toStringAsFixed(1)}",
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),

              ///<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<salaider er kaj vaki aceeeeeeeeeeeeee>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
              Align(
                  alignment: Alignment.topLeft,
                  child: Text("Select Ride",style: TextStyle(fontWeight: FontWeight.bold),)),
              SizedBox(height: 10,),
              Row(
                children: [

                  //<<<<<<<<this is a motor caical image >>>>>>>>>>>>
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.green,width: 1)
                    ),
                    height: 70,
                    width: 80,
                    child: Image.asset('assets/image/image24.png'),
                  ),


                  SizedBox(width: 20,),

                  //this is car imager >>>>><<<<<<

                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.green,width: 1),
                    ),
                    height: 70,
                    width: 80,
                    child: Image.asset('assets/image/image25.png'),
                  ),
          
          
                ],
              ),
              SizedBox(height: 18),

              // this is a custom batoon <<<<>>>>>>>>

              Custombutton(
                onTap: (){
                  Get.toNamed(AppRoute.summery);
                },
                height: 50,
                width: 100,
                color: Colors.green,
                borderRadius: BorderRadius.circular(8),
                text: "Continue",
              )
          
            ],
          ),
        ),
      ),
    );
  }
}
