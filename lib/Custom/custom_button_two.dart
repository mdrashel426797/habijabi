
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'button_two_controller.dart' show ButtonController;

class Button extends StatefulWidget {
  const Button({super.key});

  @override
  State<Button> createState() => _ButtonState();
}

class _ButtonState extends State<Button> {


  @override
  Widget build(BuildContext context) {
    return Center(
        child: GetBuilder<ButtonController>(
            builder: (controller) {
              return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [


                    GestureDetector(
                      onTap: (){
                        controller.isLiginTapped = true;
                        controller.update();
                      },
                      child: Container(
                        alignment: Alignment.center,
                        height: 60,
                        width: 110,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: controller.isLiginTapped? Colors.green : Colors.white,
                        ),
                        child: Text("User",
                          style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold
                          ),
                        ),
                      ),
                    ),




                    GestureDetector(
                      onTap: (){
                        controller.isLiginTapped = false;
                        controller.update();
                      },
                      child: Container(
                        alignment: Alignment.center,
                        height: 60,
                        width: 110,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: controller.isLiginTapped? Colors.white : Colors.green,
                        ),
                        child: Text("Rider",
                          style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold
                          ),
                        ),
                      ),
                    ),
                  ]
              );
            },
            ),
        );
    }
}