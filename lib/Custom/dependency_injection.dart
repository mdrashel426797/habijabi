
import 'package:get/get.dart';

import 'button_two_controller.dart' show ButtonController;

class DependancyInjection extends Bindings{
  void dependencies(){

    Get.lazyPut(() => ButtonController(), fenix:true);


    }
}