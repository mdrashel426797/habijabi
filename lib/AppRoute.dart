import 'package:get/get.dart';
import 'package:sagar_project/Authentication%20_Screen/creat_account.dart';
import 'package:sagar_project/Authentication%20_Screen/otpVerifyTwo.dart';

import 'package:sagar_project/Authentication%20_Screen/resetpassword.dart';
import 'package:sagar_project/Custom/customButton.dart';
import 'package:sagar_project/Authentication%20_Screen/forgetpassword.dart';
import 'package:sagar_project/Home_screen/Searching_Rider.dart';
import 'package:sagar_project/Home_screen/Summery.dart';
import 'package:sagar_project/Home_screen/choose_location.dart';
import 'package:sagar_project/Home_screen/details.dart';
import 'package:sagar_project/Home_screen/hi_rashel.dart';
import 'package:sagar_project/home_page.dart';
import 'package:sagar_project/Authentication%20_Screen/otpVerify.dart';
import 'package:sagar_project/Authentication%20_Screen/password.dart';
import 'package:sagar_project/Authentication%20_Screen/welcomePage01.dart';
import 'package:sagar_project/Authentication%20_Screen/welcomePage02.dart';
import 'package:sagar_project/Authentication%20_Screen/welcomePage03.dart';
import 'package:sagar_project/splash_screen.dart';

class AppRoute{
  static const String splashScreen = "/splashScreen";
  static const String homePage = "/homePage";
  static const String password = "/password";
  static const String welcomePage01 = "/welcomePage01";
  static const String welcomePage02 = "/welcomePage02";
  static const String welcomePage03 = "/welcomePage03";
  static const String forgetpassword = "/forgetpassword";
  static const String otpverify = "/otpverify";
  static const String resetpassword = "/resetpassword";
  static const String creatAccount = "/creatAccount";
  static const String otpverifytwo = "/otpverifytwo";
  static const String hiRashel = "/hiRashel";
  static const String chooseLocation = "/  chooseLocation";
  static const String details = "/details";
  static const String summery = "/summery";
  static const String searchingRider = "/searchingRider";








  static List<GetPage> route = [
    GetPage(name: splashScreen, page: () => SplashScreen()),
    GetPage(name: homePage, page: () => HomePage()),
    GetPage(name: password, page: () =>Password()),
    GetPage(name: welcomePage01, page: () =>Welcomepage01()),
    GetPage(name: welcomePage02, page: () =>Welcomepage02()),
    GetPage(name: welcomePage03, page: () =>Welcomepage03()),
    GetPage(name: forgetpassword, page: () =>Forgetpassword()),
    GetPage(name: otpverify, page: () =>Otpverify()),
    GetPage(name: resetpassword, page: () =>Resetpassword()),
    GetPage(name: creatAccount, page: () =>CreatAccount()),
    GetPage(name: otpverifytwo, page: () =>Otpverifytwo()),
    GetPage(name: hiRashel, page: () =>HiRashel()),
    GetPage(name: chooseLocation, page: () =>ChooseLocation()),
    GetPage(name: details, page: () =>Details()),
    GetPage(name: summery, page: () =>Summery()),
    GetPage(name: searchingRider, page: () =>SearchingRider()),



  ];

}





