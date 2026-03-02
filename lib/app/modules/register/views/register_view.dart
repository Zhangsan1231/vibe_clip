import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import 'package:get/get.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:vibe_clip/app/core/base/base_views.dart';
import 'package:vibe_clip/app/core/model/page_background_.dart';
import 'package:vibe_clip/app/core/utils/toast_util.dart';
import 'package:vibe_clip/app/core/widget/gradient_text.dart';
import 'package:vibe_clip/app/routes/app_pages.dart';
import 'package:vibe_clip/gen/assets.gen.dart';

import '../controllers/register_controller.dart';

class RegisterView extends BaseViews<RegisterController> {
  RegisterView({super.key})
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
        '注册账号',
        style: TextStyle(color: Color(0xffffffff), fontSize: 12.sp),
      ),
      backgroundColor: Colors.transparent,
    );
  }

  @override
  Widget body(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () => FocusScope.of(context).unfocus(),
      child: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        // child: Padding(                                      // ← 新增：处理键盘高度
        //   padding: EdgeInsets.only(
        //     bottom: MediaQuery.of(context).viewInsets.bottom + 80.h, // ← 关键！80.h 可自行调整（50~150 都行）
        //   ),
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            // mainAxisSize: MainAxisSize.min,               // ← 新增：让 Column 只占自身高度，才能滚动
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Gap(50),
              Image.asset(
                Assets.images.registerLogo.path,
                width: 80.w,
                height: 80.h,
              ),
              Row(
                children: [
                  Text(
                    '创建你的 ',
                    style: TextStyle(
                      color: Color(0xffffffff),
                      fontSize: 30.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  GradientText(
                    "VibeClip",
                    gradient: const LinearGradient(
                      colors: [Color(0xff25D1F4), Color(0xffA855F7)],
                    ),
                    style: TextStyle(
                      fontSize: 30.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    ' 账号',
                    style: TextStyle(
                      color: Color(0xffffffff),
                      fontSize: 30.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              Gap(10),
              Text(
                '加入全球氛围社区，记录每刻精彩 🔥',
                style: TextStyle(
                  color: Color(0xff94A3B8),
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Gap(40),

              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 25.w, vertical: 10.h),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15.h),
                  color: Color(0x60161616),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '手机号码',
                      style: TextStyle(
                        color: Color(0xff94A3B8),
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Gap(10),
                    _phoneInputField(),
                    Text(
                      '验证码',
                      style: TextStyle(
                        color: Color(0xff94A3B8),
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Gap(10),
                    _codeInpurField(),
                    Text(
                      '设置密码',
                      style: TextStyle(
                        color: Color(0xff94A3B8),
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Gap(10),
                    _passwordInputField(),
                    Gap(20),
                    _registerButton(),
                    Gap(10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '已有账号？',
                          style: TextStyle(
                            color: Color(0xff94A3B8),
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        InkWell(
                          onTap: () => Get.offNamed(Routes.LOGIN),
                          child: 
                          Text(
                          '立即登录',
                          style: TextStyle(
                            color: Color(0xff25D1F4),
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        )
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _phoneInputField() {
    final controller = Get.find<RegisterController>();

    return Container(
      // M
      child: IntlPhoneField(
        decoration: InputDecoration(
          filled: true,
          fillColor: const Color(0xFF64748B), // 深色输入框背景（和图片风格一致）
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(24.r), // 使用 .r 统一适配
            borderSide: BorderSide.none,
          ),
          contentPadding: EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: 14.h,
          ),
          hintText: "请输入手机号",
          hintStyle: TextStyle(color: Colors.grey[500], fontSize: 15.sp),
        ),
        initialCountryCode: 'CN',
        showCountryFlag: true,
        showDropdownIcon: true,
        dropdownIcon: Icon(
          Icons.keyboard_arrow_down_rounded,
          color: Colors.grey[400],
          size: 20,
        ),
        style: TextStyle(color: Colors.white, fontSize: 16.sp),
        onChanged: (phone) {
          controller.accountController.text = phone.completeNumber;
          controller.phoneNumber = phone.number; // 纯手机号（关键！）
          controller.countryCode = phone.countryCode; // "+86"（关键！）

          print('✅ 完整号码: ${phone.completeNumber}');
          print('✅ 纯手机号: ${phone.number}');
          print('✅ 国家码: ${phone.countryCode}');
          // print(controller.accountController.text);
        },
        onCountryChanged: (country) {
          print('切换国家: ${country.name} (+${country.dialCode})');
        },
      ),
    );
  }

  Widget _codeInpurField() {
    final controller = Get.find<RegisterController>();

    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: controller.codeController,
            decoration: InputDecoration(
              filled: true,
              fillColor: const Color(0xFF64748B),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(24.r), // 使用 .r 统一适配
                borderSide: BorderSide.none,
              ),
              hintText: '6位数字',
            ),
          ),
        ),
        // Spacer(),
        InkWell(
          onTap: () async {
            final result = await controller.sendSmsCode();
            ToastUtil.showInfo(Get.context!, result.message);

            print('验证码点击测试');
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 15.h),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24.r), // 使用 .r 统一适配

              border: Border.all(color: Color(0xff25D1F4)),
            ),
            margin: EdgeInsets.only(left: 20.w),
            child: Text(
              '获取验证码',
              style: TextStyle(
                color: Color(0xff25D1F4),
                fontSize: 12.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _passwordInputField() {
    final controller = Get.find<RegisterController>();

    return TextField(
      controller: controller.passwordController,
      decoration: InputDecoration(
        filled: true,
        fillColor: const Color(0xFF64748B),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24.r), // 使用 .r 统一适配
          borderSide: BorderSide.none,
        ),
        hintText: '8-20位字符，包含字母和数字',
      ),
    );
  }

  Widget _registerButton() {
    final controller = Get.find<RegisterController>();

    return InkWell(
      onTap: () async {
        final result = await controller.RegisterByPhoneCode();
        ToastUtil.showInfo(Get.context!, result.message);
        print('注册点击测试');
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 110.w, vertical: 15.h),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xff25D1F4),
              Color(0xffA855F7),

              // Color(0xff25D1F4)
            ],
          ),
          borderRadius: BorderRadius.circular(24.r), // 使用 .r 统一适配

          border: Border.all(color: Color(0xff25D1F4)),
        ),

        child: Text(
          '立即注册',
          style: TextStyle(
            color: Color(0xff25D1F4),
            fontSize: 12.sp,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
    );
  }
}
