import 'package:authing_sdk/client.dart';
import 'package:authing_sdk/result.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vibe_clip/app/core/base/base_controller.dart';
import 'package:vibe_clip/app/core/service/storage_service.dart';

class LoginController extends BaseController {

  final accountController = TextEditingController();

  final passwordController = TextEditingController();


  String get account => accountController.text.trim();
  String get password => passwordController.text.trim();
 //手机号密码登录
 Future<AuthResult> LoginByPhonePassword() async{
  final result =await AuthClient.loginByAccount(account,password);
  if(result.code == 200){
    SecureStorageService().setIdToken(result.user!.token);
    logger.d('token存储成功');
  }
  return result;
 }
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
    super.onClose();
  }

  void increment() => count.value++;
}
