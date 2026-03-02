import 'package:authing_sdk/client.dart';
import 'package:authing_sdk/result.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vibe_clip/app/core/base/base_controller.dart';
import 'package:vibe_clip/app/core/utils/toast_util.dart';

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
Future<AuthResult> sendSmsCode() async{

  print('phoneNumber = $phoneNumber');
  final result =await AuthClient.sendSms(phoneNumber);
  logger.d('result.code ${result.code}');
 return result;
  }

  //使用手机号注册
  Future<AuthResult> RegisterByPhoneCode() async {
    final result = await AuthClient.registerByPhoneCode(phoneNumber, code, password);
    logger.d('result.code ${result.code}');
        logger.d('result.code ${result.message}');
        return result;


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
