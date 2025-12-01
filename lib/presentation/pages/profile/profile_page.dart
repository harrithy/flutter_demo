import 'package:flutter/material.dart';
// 导入头像组件
import 'package:flutter_demo/presentation/widgets/avatar.dart';
// 导入个人资料页面
import 'package:flutter_demo/presentation/pages/personal/personal_information.dart';

// 仿微信我的页面
class ProfilePage extends StatelessWidget {
  // super.key 用于接收父组件传递的 key
  const ProfilePage({super.key});
  // build(BuildContext context) 用于构建 UI
  @override
  Widget build(BuildContext context) {
    // Container 组件 有 color, padding, child, key 等属性
    // SizedBox 组件 有 width, height, child, key 等属性
    // 如果需要设置一个组件的宽度和高度，可以使用 SizedBox
    // 如果需要设置一个组件的背景颜色或者添加内边距，可以使用 Container
    return Container(
      // 设置背景颜色
      color: const Color(0xFFf5f7fa),
      // Padding 组件 有三个属性 padding, child, key
      child: Column(
        children: [
          // 辅助函数
          _buildInfoBox(context),
          Expanded(child: _buildFunctionBox()),
        ],
      ),
      // Padding(
      //   // 不能直接padding: 10,
      //   // 出于安全考虑，Flutter 要求必须使用 EdgeInsets.all(10) 这样的方式
      //   // 告诉 Flutter 哪个方向的 padding 是 10
      //   // EdgeInsets.all(10) 表示所有方向的 padding 都是 10
      //   // EdgeInsets.only(top: 10, bottom: 10) 表示上和下的 padding 是 10
      //   // EdgeInsets.symmetric(horizontal: 10, vertical: 20) 表示左右 padding 是 10, 上下 padding 是 20
      //   // EdgeInsets.zero 表示没有 padding
      //   padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
      //   // Row 表示水平布局
      //   // column 表示垂直布局
      //   child: Column(children: [_buildInfoBox()]),
      // ),
    );
  }

  Widget _buildInfoBox(BuildContext context) {
    // 返回一个盒子
    return Container(
      // 设置背景颜色
      color: Colors.white,
      // 宽度是屏幕的宽度
      width: double.infinity,
      // 高度是 100
      height: 100,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
      child: GestureDetector(
        onTap: () {
          // 打开个人资料页面
          Navigator.push(context, MaterialPageRoute(builder: (context) => const PersonalInformation()));
        },
        child: Row(
          // crossAxisAlignment 表示交叉轴方向的对齐方式 start 开始 end 结束 center 中间 默认 center
          // crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Avatar(
              imageUrl:
                  'https://telegraph-image-65z.pages.dev/file/AgACAgUAAyEGAAS0fTaFAAMfaQxXMXb963esKOovurKNv6XQhzkAAgcLaxtd9mlUYwg50qTr-FMBAAMCAAN4AAM2BA.png',
              size: 50,
              borderRadius: 10,
            ),
            // 使用 SizedBox 给头像和用户信息之间添加间距
            SizedBox(width: 10),
            // 使用 Expanded 让用户信息占满剩余空间
            Expanded(
              child: _buildUserInfo(wechatId: 'Harrio', wechatName: 'ycr222222222222'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUserInfo({required String wechatId, required String wechatName}) {
    // Column 表示垂直布局
    // return Column(
    //   // mainAxisSize 表示主轴方向的尺寸 min 最小 max 最大
    //   mainAxisSize: MainAxisSize.min,
    //   // crossAxisAlignment 表示交叉轴方向的对齐方式 start 开始 end 结束 center 中间 默认 center
    //   crossAxisAlignment: CrossAxisAlignment.start,
    //   children: [
    //     Text(wechatId, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
    //     // Text(wechatName, style: const TextStyle(fontSize: 14)),
    //     Container(
    //       color: Colors.red,
    //       child: Text(wechatName, style: const TextStyle(fontSize: 14)),
    //     ),
    //   ],
    // );
    return SizedBox(
      // color: Colors.red,
      child: Column(
        // mainAxisSize 表示主轴方向的尺寸 min 最小 max 最大
        mainAxisSize: MainAxisSize.min,
        // crossAxisAlignment 表示交叉轴方向的对齐方式 start 开始 end 结束 center 中间 默认 center
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(wechatId, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          SizedBox(
            // color: Colors.red,
            child: Row(
              // 两个组件一个在最左边，一个在最右边
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(wechatName, style: const TextStyle(fontSize: 14)),
                Icon(Icons.edit, size: 14),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFunctionBox() {
    // 功能列表
    final functionList = [
      {'id': 1, 'name': '收藏', 'icon': Icons.favorite},
      {'id': 2, 'name': '朋友圈', 'icon': Icons.face_2},
      {'id': 3, 'name': '视频号', 'icon': Icons.video_call},
      {'id': 4, 'name': '卡包', 'icon': Icons.card_giftcard},
      {'id': 5, 'name': '表情', 'icon': Icons.emoji_emotions},
      {'id': 6, 'name': '设置', 'icon': Icons.settings},
    ];
    return Container(
      child: Column(
        children: [
          SizedBox(height: 10),
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(Icons.functions, size: 14),
                    Text('功能', style: const TextStyle(fontSize: 16)),
                  ],
                ),
                Icon(Icons.arrow_forward_ios, size: 14),
              ],
            ),
          ),
          SizedBox(height: 10),
          // 功能列表
          // 使用 Expanded 让 ListView 占据剩余空间
          Expanded(
            child: ListView.builder(
              itemCount: functionList.length,
              itemBuilder: (context, index) {
                // 使用 InkWell
                // 在 Flutter Web 上，GestureDetector 比 InkWell 更稳定，不会有 mouse_tracker 错误
                return GestureDetector(
                  onTap: () {
                    print(functionList[index]['name']);
                  },
                  child: Container(
                    color: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(functionList[index]['icon'] as IconData),
                            SizedBox(width: 10),
                            Text(functionList[index]['name'] as String, style: const TextStyle(fontSize: 16)),
                          ],
                        ),
                        Icon(Icons.arrow_forward_ios, size: 14),
                      ],
                    ),
                  ),
                );

                // return Container(
                //   color: Colors.white,
                //   padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                //   child: Row(
                //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //     children: [
                //       Text(functionList[index]['name'] as String, style: const TextStyle(fontSize: 16)),
                //       Icon(Icons.arrow_forward_ios, size: 14),
                //     ],
                //   ),
                // );
              },
            ),
          ),
        ],
      ),
    );
  }
}
