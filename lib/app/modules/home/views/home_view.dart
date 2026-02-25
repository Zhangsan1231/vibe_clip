import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:vibe_clip/app/core/base/base_views.dart';

import '../controllers/home_controller.dart';

class HomeView extends BaseViews<HomeController> {
  @override
  Widget? appBar(BuildContext context) {
    return null;
  }

  @override
  Widget body(BuildContext context) {
   return Container(child: Text('home'),);
  }
}