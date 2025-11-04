import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sagar_project/AppRoute.dart';
import 'package:sagar_project/Custom/custom_button_two.dart';
import 'package:sagar_project/Custom/customButton.dart';

class CreatAccount extends StatefulWidget {
  const CreatAccount({super.key});

  @override
  State<CreatAccount> createState() => _CreatAccountState();
}

class _CreatAccountState extends State<CreatAccount> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 60),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "Create Your Account",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
                SizedBox(height: 0,),
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Text(
                    "Join us to explore top Canadian-made products, \n            exclusive deals, and great rewards",
                  ),
                ),

                Text("Select your role"),
                SizedBox(height: 10,),
                Button(),
                SizedBox(height: 10,),

                Align(
                  alignment: Alignment.bottomLeft,
                  child: Text(
                    "Full Name",
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(height: 5,),
                TextFormField(
                  decoration: InputDecoration(
                    hintText: "Enter your full name",
                    border: OutlineInputBorder(),
                  ),
                ),

                SizedBox(height: 5,),

                Align(
                  alignment: Alignment.bottomLeft,
                  child: Text(
                    "Email",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                ),
                SizedBox(height: 5,),
                TextFormField(
                  decoration: InputDecoration(
                    hintText: "Enter your email address",
                    border: OutlineInputBorder(),
                  ),
                ),

                SizedBox(height: 5,),

                Align(
                  alignment: Alignment.bottomLeft,
                  child: Text(
                    "Phone",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                ),
                SizedBox(height: 5,),

                TextFormField(
                  decoration: InputDecoration(
                    hintText: "Enter your phone number",
                    border: OutlineInputBorder(),
                  ),
                ),

                SizedBox(height: 5,),

                Align(
                  alignment: Alignment.bottomLeft,
                  child: Text(
                    "password",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                ),
                SizedBox(height: 5,),

                TextFormField(
                  decoration: InputDecoration(
                    hintText: "Enter password",
                    border: OutlineInputBorder(),
                  ),
                ),

                SizedBox(height: 5,),

                Align(
                  alignment: Alignment.bottomLeft,
                  child: Text(
                    "Confirm Password",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                ),
                SizedBox(height: 5,),

                TextFormField(
                  decoration: InputDecoration(
                    hintText: "Enter password",
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 5,),

           //     >>>>>>>>>><<<<<<<<<<this is a continue battom >>>>>>>>>><<<<<<<<<

                Custombutton(
                  text: " Continue",
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(15),
                  onTap: (){
                    Get.toNamed(AppRoute.otpverifytwo);
                  },
                ),
                SizedBox(height: 5,),

                Text("or"),
                SizedBox(height: 5,),
                Custombutton(
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(15),
                  text:"Continue with Google",

                ),
                SizedBox(height: 5,),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Allready have an account? "),

                    Text("Sign in",style: TextStyle(
                      color: Colors.green,

                    ),
                    )
                  ],
                )

              ],
            ),
          ),
        ),
      ),
    );
  }
}
