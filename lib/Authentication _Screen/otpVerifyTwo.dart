import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import 'package:sagar_project/AppRoute.dart';
import 'package:sagar_project/Custom/customButton.dart';

class Otpverifytwo extends StatefulWidget {
  const Otpverifytwo({super.key});

  @override
  State<Otpverifytwo> createState() => _OtpverifytwoState();
}

class _OtpverifytwoState extends State<Otpverifytwo> {
  String otpcode = "";

  int _seconds = 57;
  bool _canResend = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _seconds = 57;
    _canResend = false;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_seconds == 0) {
        setState(() {
          _canResend = true;
          timer.cancel();
        });
      } else {
        setState(() {
          _seconds--;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _resendCode() {
    if (_canResend) {
      // এখানে OTP রিসেন্ড API কল দিতে পারো
      print("Resend OTP triggered!");
      _startTimer();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 105),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "Verify OTP",
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 5),
                child: Text(
                  "Enter your OTP which has been sent to your email \n              and completely verify your account.",
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: 10,),
              Pinput(
                length: 4,
                onChanged: (value) => otpcode = value,
                onCompleted: (value) => print("OTP Completed: $value"),
              ),
              SizedBox(height: 10,),
              Text("A code has been sent to your email"),

              SizedBox(height: 10,),

              // ✅ এখানে "Resend in 00:57" প্রফেশনালি অ্যাড করা হয়েছে
              GestureDetector(
                onTap: _canResend ? _resendCode : null,
                child: Text(
                  _canResend
                      ? "Resend"
                      : "Resend in 00:${_seconds.toString().padLeft(2, '0')}",
                  style: TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),

SizedBox(height: 15,),
              Custombutton(
                color: Colors.green,
                text: "verify",
                borderRadius: BorderRadius.circular(15),
                onTap: (){
                  Get.toNamed(AppRoute.hiRashel);
                },

              ),
            ],
          ),
        ),
      ),
    );
  }
}
