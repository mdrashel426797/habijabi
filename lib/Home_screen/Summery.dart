import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sagar_project/AppRoute.dart';
import 'package:sagar_project/Custom/customButton.dart';

class Summery extends StatefulWidget {
  const Summery({super.key});

  @override
  State<Summery> createState() => _SummeryState();
}

class _SummeryState extends State<Summery> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      ///<<<<<<<<<<<<this is a appvar>>>>>>>>>>>>>>>>>>
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Summery",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
      ),

      ///<<<<<<<<<<<<state body>>>>>>>>>>>>>>>>>>>>>>>>
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Image.asset('assets/image/image27.png', fit: BoxFit.cover),
            ),
            SizedBox(height: 10),

            Column(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                  height: 150,
                  width: 338,
                  decoration: BoxDecoration(
                    border: Border.all(width: 1, color: Colors.grey),
                    color: Color(0xFFFFFFFF),
                    borderRadius: BorderRadius.circular(10),
                  ),

                  // এখানে শুধু Column যোগ করা হয়েছে যাতে Text + Row একসাথে থাকে
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Recipient Information",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 10),

                      // নিচে Row বসানো হলো
                      Row(
                        children: [
                          Icon(Icons.person, color: Colors.green),
                          SizedBox(width: 8),
                          Text("Emma Hardy"),
                        ],
                      ),

                      SizedBox(height: 5),

                      Row(
                        children: [
                          Icon(Icons.phone, color: Colors.green),
                          SizedBox(width: 8),
                          Text("(555) 123-4567"),
                        ],
                      ),
                      SizedBox(height: 5),
                      Row(
                        children: [
                          Icon(Icons.location_on, color: Colors.green),
                          SizedBox(width: 6),
                          Text("Mangunsari Park, Purwokerto City"),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10),
                Container(
                  height: 157,
                  width: 337,
                  decoration: BoxDecoration(
                    border: Border.all(width: 1, color: Colors.grey),
                    color: Color(0xFFFFFFFF),
                  ),

                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Parcel Details",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Row(
                          children: [
                            Icon(Icons.payment_rounded, color: Colors.green),
                            SizedBox(width: 6),
                            Text("Parcel Type: Gift"),
                          ],
                        ),
                        SizedBox(height: 6),
                        Row(
                          children: [
                            Icon(Icons.ac_unit_sharp, color: Colors.green),
                            SizedBox(width: 6),
                            Text("Parcel Value :  \$ 100"),
                          ],
                        ),

                        SizedBox(height: 6),
                        Row(
                          children: [
                            Icon(Icons.lightbulb_rounded, color: Colors.green),
                            SizedBox(width: 6),
                            Text("Distance: 5 KM"),
                          ],
                        ),

                        SizedBox(height: 6),
                        Row(
                          children: [
                            Icon(
                              Icons.accessibility_sharp,
                              color: Colors.green,
                            ),
                            SizedBox(width: 6),
                            Text("Delivery Charge: \$10"),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 10),

                ///<<<<<<<<<<this is a custom batton>>>>>>>>>>>>>
                Custombutton(
                  onTap: () {
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 10,
                      ),
                    );
                    Get.toNamed(AppRoute.searchingRider);
                  },

                  color: Colors.green,
                  borderRadius: BorderRadius.circular(8),
                  text: "sent Request",
                  style: TextStyle(color: Colors.white),
                ),
              ],
            ),
            SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
