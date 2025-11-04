import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sagar_project/AppRoute.dart';
import 'package:sagar_project/Home_screen/choose_location.dart';

class HiRashel extends StatefulWidget {
  const HiRashel({super.key});

  @override
  State<HiRashel> createState() => _HiRashelState();
}

class _HiRashelState extends State<HiRashel> {
  final TextEditingController _searchController = TextEditingController();

  int indexNum = 0;

  List<IconData> icon = [
    Icons.home,
    Icons.search,
    Icons.person,
    Icons.settings,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 60),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                height: 88,
                width: double.maxFinite,
                decoration: BoxDecoration(
                  color: Colors.white70,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(shape: BoxShape.circle),
                      child: ClipOval(
                        child: Image.asset('assets/image/profile.jpg'),
                      ),
                    ),
                    SizedBox(width: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Column(
                          children: [
                            Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 10,
                              ),
                            ),
                            Text("Md Rashel"),
                            SizedBox(height: 3),
                            Row(
                              children: [
                                Icon(Icons.location_on),
                                Text(" dhaka bangladesh"),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                    Spacer(),
                    Icon(Icons.notifications_active),
                  ],
                ),
              ),

              ///<================= this one is track your parcel container =================>
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 5,
                  vertical: 10,
                ),
                child: Container(
                  height: 160,
                  width: double.maxFinite,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 15,
                      horizontal: 10,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "Track your Parcel",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        const SizedBox(height: 5),
                        const Text(
                          "Please enter your order id",
                          style: TextStyle(color: Colors.white),
                        ),
                        const SizedBox(height: 15),
                        TextField(
                          controller: _searchController,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            hintText: "Enter Order ID...",
                            hintStyle: const TextStyle(color: Colors.white70),
                            suffixIcon: const Icon(
                              Icons.search,
                              color: Colors.white,
                            ),
                          ),
                          style: const TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 0),
              Column(
                children: [
                  Container(
                    height: 180,
                    width: double.maxFinite,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.green, Colors.greenAccent],
                         begin: Alignment.topLeft,
                         end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(25.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Fast. Reliable.Hassle- \n Free Parcel Delivery.",
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            "Your trusted partner for fast & \n safe,  deliveries. Send or receive \n with  ease. Start shipping today!",
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Column(
                children: [
                  /// this is a create new shipment batton
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ChooseLocation(),
                        ),
                      );
                    },
                    child: Container(
                      height: 60,
                      width: double.maxFinite,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: Colors.green, width: 1),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Row(
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10),
                              child: Image.asset("assets/image/box (1) 1.png"),
                            ),
                          ),

                          ///  <<<<<<<<<<<//////>>>>>>>>>>>>>>>
                          Text(
                            "Create New Shipment",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20),

                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Recent",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(height: 20),

                  Column(
                    children: [
                      Container(
                        height: 86,
                        width: double.maxFinite,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.green, width: 1),
                          borderRadius: BorderRadius.circular(8),
                        ),

                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 8,
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.backup_table,
                                size: 30,
                                color: Colors.yellow,
                              ),
                              SizedBox(width: 12),

                              //<<<<<<<<<<robert downy>>>>>>>>>>>>
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Robert Downy",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  Text("D.I Panjaitan Street, Purwokerto City"),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.calendar_month_outlined,
                                        size: 25,
                                        color: Colors.yellow,
                                      ),
                                      SizedBox(width: 10),
                                      Text("10 April 2025 , 10:30 am"),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),

                  ///<<<<<<<<<<<22222222222>>>>>>>>>>>>>>>>>
                  ///
                  Column(
                    children: [
                      Container(
                        height: 86,
                        width: double.maxFinite,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.green, width: 1),
                          borderRadius: BorderRadius.circular(8),
                        ),

                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 8,
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.backup_table, size: 30),
                              SizedBox(width: 12),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Robert Downy",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  Text("D.I Panjaitan Street, Purwokerto City"),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.calendar_month_outlined,
                                        size: 25,
                                      ),
                                      SizedBox(width: 10),
                                      Text("10 April 2025 , 10:30 am"),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),

                  ///<<<<<<<<<<<<<<<333333333>>>>>>>>>>>>
                  ///
                  Column(
                    children: [
                      Container(
                        height: 86,
                        width: double.maxFinite,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.green, width: 1),
                          borderRadius: BorderRadius.circular(8),
                        ),

                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 8,
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.backup_table, size: 30),
                              SizedBox(width: 12),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Robert Downy",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  Text("D.I Panjaitan Street, Purwokerto City"),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.calendar_month_outlined,
                                        size: 25,
                                      ),
                                      SizedBox(width: 10),
                                      Text("10 April 2025 , 10:30 am"),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),


      //<<<<<<<<<<<<<<<bottomnavigatoion var >>>>>>>>>>>>>>>>>>>>>>>

      bottomNavigationBar: Container(
        height: 70,
        color: Colors.white,
        child: Row(
          children: List.generate(icon.length, (index) {
            return Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    indexNum = index;
                  });
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: indexNum == index
                        ? Colors.greenAccent
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        icon[index],
                        color: indexNum == index ? Colors.black : Colors.grey,
                        size: 25,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        ["Home", "Search", "Profile", "Settings"][index],
                        style: TextStyle(
                          color: indexNum == index ? Colors.black : Colors.grey,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
