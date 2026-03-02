import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:vibe_clip/app/modules/home/controllers/home_controller.dart';

class AppbarWidget extends StatefulWidget {
  AppbarWidget({Key? key}) : super(key: key);

  @override
  _AppbarWidgetState createState() => _AppbarWidgetState();
}

class _AppbarWidgetState extends State<AppbarWidget> {
  // 当前选中的 Tab 下标（响应式）
  final RxInt selectedTab = 0.obs;

  // Tab 标题列表（可随意增删）
  final List<String> tabTitles = [
    'Following',
    'For you',
    'Nearby',
    'Friends',
    'Live',
    'Recommend',
  ];
  // 点击切换 Tab（后面可以在这里切换页面内容）
  void changeTab(int index) {
    selectedTab.value = index;
    // TODO: 这里可以切换 PageView / IndexedStack 等内容
    print('切换到 Tab: ${tabTitles[index]}');
  }
  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: IconButton(
        onPressed: () {},
        icon: Icon(Icons.video_chat_rounded, color: Colors.black),
      ),
      centerTitle: true,
      title: Obx(() => SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: 
            List.generate(tabTitles.length, (index) => _buildTabItem(index))
          ,
        ),
      )),
      actions: [
        IconButton(onPressed: (){}, icon: Icon(Icons.search_rounded))
      ],
      backgroundColor: Colors.transparent,
      // flexibleSpace: IconButton(onPressed: () {}, icon: Icon(Icons.search)),
    );
 
  }
  // 抽离单个 Tab 项（带选中高亮 + 下划线）
Widget _buildTabItem(int index) {
  // final controller = Get.find<HomeController>();
  final bool isSelected = selectedTab.value == index;
    // final bool isSelected = controller.selectedTab.value == index;

  final String title = tabTitles[index];

  return GestureDetector(
    onTap: () => changeTab(index),
    behavior: HitTestBehavior.opaque,
    child: Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              color: isSelected ? Colors.black : Colors.black54,
            ),
          ),
          SizedBox(height: 6.h),
          // 下划线指示器（选中时显示）
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: isSelected ? 28.w : 0,
            height: 3.h,
            decoration: BoxDecoration(
              color: isSelected ? Colors.black : Colors.transparent,
              borderRadius: BorderRadius.circular(2.r),
            ),
          ),
        ],
      ),
    ),
  );
}

}

// 抽离单个 Tab 项（带选中高亮 + 下划线）
Widget _buildTabItem(int index) {
  final controller = Get.find<HomeController>();
  final bool isSelected = controller.selectedTab.value == index;
  final String title = controller.tabTitles[index];

  return GestureDetector(
    onTap: () => controller.changeTab(index),
    behavior: HitTestBehavior.opaque,
    child: Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              color: isSelected ? Colors.black : Colors.black54,
            ),
          ),
          SizedBox(height: 6.h),
          // 下划线指示器（选中时显示）
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: isSelected ? 28.w : 0,
            height: 3.h,
            decoration: BoxDecoration(
              color: isSelected ? Colors.black : Colors.transparent,
              borderRadius: BorderRadius.circular(2.r),
            ),
          ),
        ],
      ),
    ),
  );
}
