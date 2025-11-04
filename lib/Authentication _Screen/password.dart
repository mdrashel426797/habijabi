import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sagar_project/AppRoute.dart';
import 'package:sagar_project/Custom/customButton.dart';

class Password extends StatefulWidget {
  const Password({super.key});

  @override
  State<Password> createState() => _PasswordState();
}

class _PasswordState extends State<Password> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Welcome Back", style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
            SizedBox(height: 3,),
            Text("Log in to continue shopping and \n"
                "enjoy personalized offers"),
            SizedBox(height: 10,),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "       Email or phone number",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.person),
                    SizedBox(width: 8),
                    Expanded(
                      child: TextFormField(
                        decoration: InputDecoration(
                          labelText: "Rashel",
                          hintText: "Enter your name",
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 5,),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "       Password",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.person),
                    SizedBox(width: 8),
                    Expanded(
                      child: TextFormField(
                        decoration: InputDecoration(
                          labelText: "Rashel",
                          hintText: "Enter your name",
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 15,),
            Align(
              alignment: Alignment.topRight,


              child: GestureDetector(
                onTap: (){
                  Get.toNamed(AppRoute.forgetpassword);

              },
                child: Text("Forgot password?",
                    style: TextStyle(color: Colors.green)),
              ),


            ),
            SizedBox(height: 15,),

               Custombutton(
                 onTap: (){
                   Get.toNamed(AppRoute.creatAccount);
                 },
                color: Colors.green,
                borderRadius: BorderRadius.circular(15),
                text: "Sing up", // "Sign up" টাইপো ঠিক করা উচিত, কিন্তু আমি বদলাইনি
                style: TextStyle(color: Colors.white),
              ),

            SizedBox(height: 5,),
            Text("or"),
            SizedBox(height: 5,),
            Custombutton(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              text: "Continue with Google",
            ),
            SizedBox(height: 5,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Don’t have an account? "),

                GestureDetector(

                  onTap: (){
                    Get.toNamed(AppRoute.creatAccount);
                  },
                  child: Text("Create Account",
                      style: TextStyle(color: Colors.green)
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}