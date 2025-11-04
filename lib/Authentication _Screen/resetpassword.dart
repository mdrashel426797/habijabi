import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sagar_project/AppRoute.dart';
import 'package:sagar_project/Custom/customButton.dart';

class Resetpassword extends StatefulWidget {
  const Resetpassword({super.key});

  @override
  State<Resetpassword> createState() => _ResetpasswordState();
}

class _ResetpasswordState extends State<Resetpassword> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     body: Center(
       child: Padding(
         padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 90),
         child: Column(
           children: [
             Text("Reset Password",
             style: TextStyle(
               fontSize: 24,
               fontWeight: FontWeight.bold,
               color: Colors.green,
             ),
             ),
            SizedBox(height: 0,),
             Align(
                alignment: Alignment.center,
                 child: Padding(
                   padding: const EdgeInsets.symmetric(horizontal: 30,),
                   child: Text("Please set a new password to secure your account and regain access"),
                 )),



Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text("password",
    style: TextStyle(
      fontSize: 15,
      fontWeight: FontWeight.bold,
    ),
    ),
    SizedBox(height: 10,),
    TextFormField(
      decoration: InputDecoration(
      hintText: "Create a password",
        border: OutlineInputBorder(),

      ),
    ),
  ],
),

SizedBox(height: 10,),
             Column(
               crossAxisAlignment: CrossAxisAlignment.start,
               children: [
                 Text("Confirm New Password",style: TextStyle(
                   fontSize: 15,
                   fontWeight: FontWeight.bold,
                 ),
                 ),
                 SizedBox(height: 10,),
                 TextFormField(
                   decoration: InputDecoration(
                     hintText: "Re-enter your new password",
                     border: OutlineInputBorder(),
                   ),
                 ),
               ],
             ),


SizedBox(height: 15,),


Custombutton(
color: Colors.green,
  text: 'save changer',
  borderRadius: BorderRadius.circular(15),
  onTap: () async{
    FocusScope.of(context).unfocus();
    Get.toNamed(AppRoute.resetpassword);

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        Future.delayed(Duration(seconds: 30), () {
          Navigator.of(context).pop();
          Get.toNamed(AppRoute.password);
        });
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.check_circle,
                    color: Colors.green, size: 60),
                const SizedBox(height: 15),
                Text(
                  "Password Changed!",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  "Your can now use your new password to login to your account.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 13,
                  ),
                ),
                Custombutton(
                  onTap: (){
                    Get.toNamed(AppRoute.password);
                  },
                  color: Colors.red,
                  text: "longin",
                  borderRadius: BorderRadius.circular(15),
                ),


              ],
            ),
          ),
        );
      },
    );
  },
),


           ],
         ),
       ),
     ),
    );
  }
}
