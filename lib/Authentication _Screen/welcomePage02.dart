import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sagar_project/AppRoute.dart';

import '../Custom/customButton.dart' show Custombutton;

class Welcomepage02 extends StatefulWidget {
  const Welcomepage02({super.key});

  @override
  State<Welcomepage02> createState() => _Welcomepage02State();
}

class _Welcomepage02State extends State<Welcomepage02> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10,vertical: 119),
        child: Column(
          children: [
            Container(
              child: Image.asset('assets/image/image2.png',fit: BoxFit.cover,),
            ),
            SizedBox(height: 10,),
            Text("Fast Deliveries, Anytime",style: TextStyle(color: Colors.green,fontWeight: FontWeight.bold,fontSize: 24),),
            SizedBox(height: 10,),
            Text("Need a quick delivery? Simply book a ride, and we’ll take care of the rest. Trust us to get your parcels to their destination, safely and on time.")
          ],

        ),
      ),
    );
  }
}
