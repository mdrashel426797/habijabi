import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import 'package:sagar_project/AppRoute.dart';
import 'package:sagar_project/Custom/customButton.dart';

class Otpverify extends StatefulWidget {
  const Otpverify({super.key});

  @override
  State<Otpverify> createState() => _OtpverifyState();
}

class _OtpverifyState extends State<Otpverify> {
  String otpCode = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Center(
            child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 100),
                child: Column(
                  children: [
                  Text(
                  "Verify OTP",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
                SizedBox(height: 10),
                Align(
                    alignment: Alignment.center,
                    child:Text("Enter your OTP which has been sent to your phone and completely verify your account.",
                    style: TextStyle(fontSize: 12),
              textAlign: TextAlign.center,
            ),
        ),
      SizedBox(height: 30),


      // OTP Field
      Pinput(
        length: 4,
        onChanged: (value) => otpCode = value,
        onCompleted: (value) => print("OTP Completed: $value"),

      ),

       SizedBox(height: 40),
      Custombutton(
        color: Colors.green,
        text: "Verify",
        borderRadius: BorderRadius.circular(15),
        onTap: () {

            Get.toNamed(AppRoute.resetpassword);

        },
      ),
      ],
    ),
    ),
    ),
    );
  }
}

