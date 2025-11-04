import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sagar_project/AppRoute.dart';
import 'package:sagar_project/Authentication%20_Screen/welcomePage01.dart';
import 'package:sagar_project/Authentication%20_Screen/welcomePage02.dart';
import 'package:sagar_project/Authentication%20_Screen/welcomePage03.dart';
import 'package:sagar_project/Helper/shared_pref/shared_pref.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import 'Custom/customButton.dart';

class HomePage extends StatefulWidget {


  HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  final PageController controller = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          ///===========Pages=========
          Expanded(
            child: PageView(
              controller: controller,
              children: [
                Welcomepage01(),
                Welcomepage02(),
                Welcomepage03(),
              ],
            ),
          ),

          //SizedBox(height: 10,),
          //===========Indicator=========

          SmoothPageIndicator(
            controller: controller,
            count: 3,
            effect: const WormEffect(
              activeDotColor: Colors.deepPurple,
              dotColor: Colors.grey,
              dotHeight: 15,
              dotWidth: 18,
              spacing: 8,
              type: WormType.thinUnderground,
            ),
          ),

          SizedBox(height: 30),

          //===========CustomButton=========
          Custombutton(
            onTap: (){
              SharedPrefsHelper.setBool(SharedPrefsHelper.onBoarding, true);
              Get.toNamed(AppRoute.hiRashel);
            },
            color: Colors.green,
            borderRadius: BorderRadius.circular(20),
            text: "sing up",
          ),

          SizedBox(height:20),

          Custombutton(
            onTap: (){
              SharedPrefsHelper.setBool(SharedPrefsHelper.onBoarding, true);
              Get.toNamed(AppRoute.password);
            },
            color: Colors.green,
            borderRadius: BorderRadius.circular(20),
            text: "Sing in",
          ),

          SizedBox(height: 35),

        ],
      ),
    );
  }
}

