import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sagar_project/AppRoute.dart';
import 'package:sagar_project/Custom/customButton.dart';

class SearchingRider extends StatefulWidget {
  const SearchingRider({super.key});

  @override
  State<SearchingRider> createState() => _SearchingRiderState();
}

class _SearchingRiderState extends State<SearchingRider> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
appBar: AppBar(
  centerTitle: true,
  title: Text("searchingRider",style: TextStyle(fontWeight: FontWeight.bold),),
),


      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),

        child: Column(
          children: [
             Container(
               child: Image.asset('assets/image/image29.png'),

              ),

            SizedBox(height: 5,),

            Align(
            alignment: Alignment.topLeft,
            child: Text("searching Rider",style: TextStyle(fontWeight: FontWeight.bold),)),
            SizedBox(height: 10,),

            Column(
              children: [
                Container(
                  height: 129,
                  width:double.maxFinite,
                  decoration: BoxDecoration(
                    color: Color(0xFFFFFFFF),
                    borderRadius: BorderRadius.circular(8)
                  ),
                  child:
                  Padding(
                    padding:EdgeInsets.symmetric(horizontal: 10,vertical: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Recipient Information",style: TextStyle(fontWeight: FontWeight.bold),),
                        SizedBox(height: 10,),
                        Row(
                          children: [
                            Icon(Icons.person,color: Colors.green,),
                            SizedBox(width: 10,),
                            Text("Emma Hardy",style: TextStyle(color: Colors.green),)
                          ],
                        ),
                        Row(
                          children: [
                            Icon(Icons.phone,color: Colors.green,),
                            SizedBox(width: 10,),
                            Text("(555) 123-4567",style: TextStyle(color: Colors.green),),
                          ],
                        ),
                        Row(
                          children: [
                            Icon(Icons.location_on,color: Colors.green,),
                            SizedBox(width: 10,),
                            Text("Mangunsari Park, Purwokerto City",style: TextStyle(color: Colors.green),),
                          ],
                        ),

                      ],
                    ),

                  ),
                ),
                SizedBox(height: 10,),


                Container(
                  height: 140,
                  width: double.maxFinite,
                 decoration: BoxDecoration(
                   color: Color(0xFFFFFFFF),

                 ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Parcel Details",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.green),

                        ),
                        Row(
                          children: [
                            Icon(Icons.add_box_outlined,color: Colors.green,),
                            SizedBox(width: 5,),
                            Text("Parcel Type: Gift",style: TextStyle(color: Colors.green),),
                          ],
                        ),
                        Row(
                          children: [
                            Icon(Icons.ac_unit_outlined,color: Colors.green,),
                            SizedBox(width: 5,),
                            Text("Parcel Value:  \$ 100",style: TextStyle(color: Colors.green),),
                          ],
                        ),
                        Row(
                          children: [
                            Icon(Icons.account_box,color: Colors.green,),
                            SizedBox(width: 5,),
                            Text("Distance: 5 KM",style: TextStyle(color: Colors.green),),
                          ],
                        ),
                        Row(
                          children: [
                            Icon(Icons.add_business_rounded,color: Colors.green,),
                            SizedBox(width: 5,),
                            Text("Delivery Charge: \$10",style: TextStyle(color: Colors.green),)
                          ],
                        ),

                      ],
                    ),
                  ),

                ),

                //<<<<<<<<<<<<<this is custom buton>>>>>>>>>>>>>>>



                Custombutton(
                  border: Border.all(color:Colors.red,width: 2),
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(8),
                  text: "Cancel Ruquest",style: TextStyle(color: Colors.white),

                  onTap: (){



                    // <<<<<<<<<<<<<<<<<<<<THIS IS A showmodalbottomsheet>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>

                    showModalBottomSheet(
                      context: context,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                      ),
                      builder: (context) {
                        return Container(
                          height: 400,
                          padding: EdgeInsets.all(20),
                          child: Column(
                            children: [
                              Text("Searching Rider...",
                                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                              SizedBox(height: 20),
                              CircularProgressIndicator(color: Colors.green),
                              SizedBox(height: 20),
                              Text("Please wait while we find the nearest rider."),
                              SizedBox(height: 10),

                              //<<<<<<<<<<<<<<THIS IS A CUSTOM YES BATON>>>>>>>>>>>>>>>>>>

                              Custombutton(
                                onTap: (){
                                  Get.toNamed(AppRoute.hiRashel);
                                },
                                borderRadius: BorderRadius.circular(8),
                                color: Colors.green,
                                text: "YES",
                              ),

                              SizedBox(height: 10),

                              // CUSTOM BATON 2 <<<<<<<<<<<<<<<<<<<<<<<>>>>>>>>>>>>>>>>>


                              Custombutton(
                                onTap: (){
                                  Get.toNamed(AppRoute.searchingRider);
                                },
                                borderRadius: BorderRadius.circular(8),
                                color: Colors.green,
                                text: "NO",
                              ),

                            ],
                          ),
                        );
                      },
                    );



                  },
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
