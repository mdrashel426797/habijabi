import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sagar_project/AppRoute.dart';
import 'package:sagar_project/Custom/customButton.dart';

class Welcomepage01 extends StatefulWidget {
  const Welcomepage01({super.key});

  @override
  State<Welcomepage01> createState() => _Welcomepage01State();
}

class _Welcomepage01State extends State<Welcomepage01> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 100),
        child: Column(
          children: [
            Image.asset(
              'assets/image/image1.png',
              fit: BoxFit.cover,
            ),
            SizedBox(height: 5,),
            Text("Welcome to [App Name],",style: TextStyle(color: Colors.green,fontWeight: FontWeight.bold,fontSize: 24),),
            SizedBox(height: 5,),
            Text("Your go-to solution for fast, reliable parcel delivery. Whether you're sending or receiving, we make it easy and quick."
                "Your go-to solution for fast, reliable parcel delivery. Whether you're sending or receiving, we make it easy and quick."),

          ],
        ),
      ),
    );
  }
}
