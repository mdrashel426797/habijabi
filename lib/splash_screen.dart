import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sagar_project/AppRoute.dart';
import 'package:sagar_project/Helper/shared_pref/shared_pref.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  navigator() async {
    bool? onBoarding = await SharedPrefsHelper.getBool(
      SharedPrefsHelper.onBoarding,
    );
    Future.delayed(const Duration(seconds: 3), () {
      if (onBoarding == true){
        Get.offNamed(AppRoute.hiRashel);
      } else {
        Get.offNamed(AppRoute.homePage);
      }
    });
  }

  @override
  void initState() {
    navigator();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Container(
              height: 200,
              width: 200,
              decoration: BoxDecoration(
                color: Colors.blueAccent,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.green, width: 5),
              ),
              child: Align(
                alignment: Alignment.center,
                child: Text(
                  "Rashel",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
