import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:vibe_clip/app/core/base/base_views.dart';
import 'package:vibe_clip/app/core/widget/appbar_widget.dart';
import 'package:vibe_clip/app/core/widget/bottom_navigation_bar_widget.dart';

import '../controllers/home_controller.dart';

class HomeView extends BaseViews<HomeController> {

@override
  Widget? bottomNavigationBar(BuildContext context) {
    // TODO: implement bottomNavigationBar
    return BottomNavigationBarWidget();
  }

  @override
  Widget? appBar(BuildContext context) {
    return AppbarWidget();
  }

  @override
  Widget body(BuildContext context) {
    int _currentIndex = 0;
    return Container();
  }
}
