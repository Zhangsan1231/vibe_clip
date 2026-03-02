import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import 'package:get/get.dart';
import 'package:vibe_clip/app/core/base/base_views.dart';
import 'package:vibe_clip/app/core/model/page_background_.dart';
import 'package:vibe_clip/app/core/utils/toast_util.dart';
import 'package:vibe_clip/app/routes/app_pages.dart';
import 'package:vibe_clip/gen/assets.gen.dart';

import '../controllers/login_controller.dart';

class LoginView extends BaseViews<LoginController> {
  LoginView({super.key})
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
      leading: IconButton(
        onPressed: () {},
        icon: Icon(Icons.arrow_back_ios_new, color: Color(0xffffffff)),
      ),
      title: Text(
        'VibeClip Secure Login',
        style: TextStyle(color: Color(0xffffffff), fontSize: 12.sp),
      ),
      backgroundColor: Colors.transparent,
    );
  }

  @override
  Widget body(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 25.w),

      child: Column(
        // mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Gap(50.h),
          Text(
            'VibeClip',
            style: TextStyle(
              color: Color(0xffffffff),
              fontSize: 36.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          Gap(20.h),
          Text(
            'Welcome back. Experience the vibe.',
            style: TextStyle(
              color: Color(0xff94A3B8),
              fontSize: 18.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
          Gap(20.h),
          Text(
            'Email or Username',
            style: TextStyle(
              color: Color(0xffCBD5E1),
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
          Gap(20.h),
          // Email or Username 输入框
          TextField(
            controller: controller.accountController,
            // keyboardType: TextInputType.emailAddress, // 邮箱专用，更友好
            // textInputAction: TextInputAction.next, // 回车键变成“下一项”
            autocorrect: false,
            enableSuggestions: false,
            enableIMEPersonalizedLearning: false,
            smartDashesType: SmartDashesType.disabled, // 关闭智能破折号
            smartQuotesType: SmartQuotesType.disabled, // 关闭智能引号（关键！）
            decoration: InputDecoration(
              hintText: 'yourname@vibe.com',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(24.h),
              ),
            ),
          ),
          Gap(20.h),
          Text(
            'Password',
            style: TextStyle(
              color: Color(0xffCBD5E1),
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
          Gap(20.h),
          TextField(
            controller: controller.passwordController,
            decoration: InputDecoration(
              hintText: 'Enter password',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(24.h),
              ),
            ),
          ),
          Gap(10),
          InkWell(
            onTap: () => Get.toNamed(Routes.FORGOT_PASSWORD),
            child: Align(
              alignment: Alignment.centerRight,
              child: Text(
                'Forgot Password?',
                style: TextStyle(
                  color: Color(0xff94A3B8),
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ),
          Gap(40.h),
          InkWell(
            onTap: () async {
              final reuslt = await controller.LoginByPhonePassword();
              // logger.d('user ${reuslt.user?.token}');
              if (reuslt.code == 200) {
                ToastUtil.showInfo(context, '登录成功,即将跳转首页');
                await Future.delayed(const Duration(seconds: 2));   // ← 延迟 2 秒
                Get.offNamed(Routes.HOME);
              } else {
                ToastUtil.showInfo(context, reuslt.message);
              }
            },
            child: Container(
              alignment: Alignment.center,
              padding: EdgeInsets.symmetric(horizontal: 130.w, vertical: 14.h),
              decoration: BoxDecoration(
                color: Color(0xff00EEFF),
                borderRadius: BorderRadius.circular(24.h),
              ),
              child: Text(
                'Sign In',
                style: TextStyle(
                  color: Color(0xff050505),
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ),

          Gap(20.h),

          Row(
            children: [
              Text(
                'Don‘t have an account?',
                style: TextStyle(
                  color: Color(0xff64748B),
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
              InkWell(
                onTap: () => Get.toNamed(Routes.REGISTER),
                child: Text(
                  'Join the vibe',
                  style: TextStyle(
                    color: Color(0xff00EEFF),
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
