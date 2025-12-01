import 'package:flutter/material.dart';
import 'package:flutter_demo/presentation/widgets/avatar.dart';

// 左中右布局
// 用于实现左中右布局
// 左边是标题，右边是图标，中间是内容
class LeftMiddleRight extends StatelessWidget {
  const LeftMiddleRight({super.key, required this.title, required this.icon, required this.content});

  final String title;
  final IconData icon;
  final String content;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
      color: Colors.white,
      // 设置文字大小
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(fontSize: 18)),
          _buildRight(),
        ],
      ),
    );
  }

  Widget _buildRight() {
    return Row(
      children: [
        // 如果 title 是我的二维码，那么 content 就是 Icon(Icons.qr_code_2_outlined),不显示Text
        if (title == '我的二维码')
          Icon(Icons.qr_code_2_outlined)
        else if (title == '头像')
          const Avatar(
            imageUrl:
                'https://image.harrio.xyz/file/AgACAgUAAyEGAAS0fTaFAAMwaS1gx-FVgf_8oYwBUarkcplDzPYAAgYMaxuc92lV8NDTvP__xjABAAMCAAN4AAM2BA.png',
            size: 50,
            borderRadius: 10,
          )
        else
          Text(content, style: const TextStyle(fontSize: 18)),
        Icon(icon),
      ],
    );
  }
}
