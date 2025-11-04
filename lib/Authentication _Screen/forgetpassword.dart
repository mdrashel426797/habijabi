import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sagar_project/AppRoute.dart';
import 'package:sagar_project/Custom/customButton.dart';

class Forgetpassword extends StatefulWidget {
  const Forgetpassword({super.key});

  @override
  State<Forgetpassword> createState() => _ForgetpasswordState();
}

class _ForgetpasswordState extends State<Forgetpassword> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
  appBar: AppBar(),


      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15,vertical: 15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Align(
              alignment: Alignment.center,
                child: Text("Forgot Password",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold,color:Colors.green),)),
            SizedBox(height: 20,),
            Align(
          alignment: Alignment.topRight,
          child: Text("Enter the phone number associated with \n your account and we’ll send you OTP to reset your password")),
            SizedBox(height: 20,),
            TextFormField(
              decoration: InputDecoration(
                labelText: "Ex:880",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20,),


            // THIS IS A CONFAROM BATTOM

            Custombutton(
              onTap: (){
                Get.toNamed(AppRoute.otpverify);
              },
              color: Colors.green,
              borderRadius: BorderRadius.circular(15),
              text: 'Confirm',

            ),
          ],


        ),
      ),
     // backgroundColor: Colors.blueAccent,
    );
  }
}
