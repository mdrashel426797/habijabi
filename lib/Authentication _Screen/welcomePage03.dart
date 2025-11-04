import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sagar_project/AppRoute.dart';

import '../Custom/customButton.dart' show Custombutton;

class Welcomepage03 extends StatefulWidget {
  const Welcomepage03({super.key});

  @override
  State<Welcomepage03> createState() => _Welcomepage03State();
}

class _Welcomepage03State extends State<Welcomepage03> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
body: Padding(
  padding: EdgeInsets.symmetric(horizontal: 10,vertical: 70),
  child: Column(
    children: [
      Container(
        child: Image.asset('assets/image/image3.png'),
      ),
      SizedBox(height: 10,),
      Text("Ready to Deliver?",style: TextStyle(color: Colors.green,fontWeight: FontWeight.bold,fontSize: 20),),
      SizedBox(height: 10,),
      Text("Let’s get your parcels moving! With just a few taps, your package is on its way. Speedy, secure, and hassle-free deliveries—every time.")
    ],
  ),
),
    );
  }
}
