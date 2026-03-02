import 'package:get/get.dart';
import 'package:vibe_clip/app/core/base/base_controller.dart';

class HomeController extends BaseController {
  //TODO: Implement HomeController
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
  // 新增：底部导航
  final RxInt currentBottomIndex = 0.obs;
  void changeBottomIndex(int index) {
    if (index == 2) {                    // 中间是“发布”按钮
      // 这里可以弹发布页面或弹窗
      Get.toNamed('/publish');           // 或 Get.bottomSheet(PublishSheet());
      return;
    }
    currentBottomIndex.value = index;
    print('切换到底部 Tab: $index');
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
