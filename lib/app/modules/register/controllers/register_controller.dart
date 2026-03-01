import 'package:authing_sdk/client.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vibe_clip/app/core/base/base_controller.dart';

class RegisterController extends BaseController {
  final accountController = TextEditingController();
  final codeController = TextEditingController();
  final ScrollController scrollController = ScrollController();

  final passwordController = TextEditingController();
  // ========== 新增这两个字段 ==========
  String phoneNumber = '';      // 纯手机号
  String countryCode = '+86';   // 国家码（带+）

  String get account => accountController.text.trim();
  String get password => passwordController.text.trim();
  // AuthRepositoryImpl authImpl = AuthRepositoryImpl();
  String get code => codeController.text.trim();

//手机号注册


//发送短信验证码
Future<void> sendSmsCode() async{

  print('phoneNumber = $phoneNumber');
  final result =await AuthClient.sendSms(phoneNumber);
  logger.d('result.code ${result.code}');
  }

  //TODO: Implement RegisterController

  final count = 0.obs;
  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    scrollController.dispose();   // 防止内存泄漏
    super.onClose();
  }

  void increment() => count.value++;
}
