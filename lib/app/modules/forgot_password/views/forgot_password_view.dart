import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:vibe_clip/app/core/base/base_views.dart';
import 'package:vibe_clip/app/core/model/page_background_.dart';
import 'package:vibe_clip/gen/assets.gen.dart';

import '../controllers/forgot_password_controller.dart';

class ForgotPasswordView extends BaseViews<ForgotPasswordController> {
    ForgotPasswordView({super.key})
    : super(
        bgImage: PageBackground(
          imagePath: Assets.images.bacgroundImage.path,
          top: 0.0,
          left: 0.0,
          width: 375.w,
          height: 812.h + MediaQuery.of(Get.context!).padding.top,
          fit: BoxFit.fitHeight, // 建議用 cover 全屏鋪滿
        ),
        statusBarColor: Colors.transparent,

        statusBarIconBrightness: Brightness.light, // 看圖片顏色決定
      );

  @override
  Widget? appBar(BuildContext context) {
   return AppBar(
    leading: IconButton(onPressed: () {
      Get.back();
    }, icon: Icon(Icons.arrow_back_ios_new)),
    backgroundColor: Colors.transparent,
    title: Text(
        '忘记密码',
        style: TextStyle(color: Color(0xffffffff), fontSize: 12.sp),
      ),
   );
  }

  @override
  Widget body(BuildContext context) {
   return Text('');
  }
}