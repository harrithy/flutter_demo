import 'package:flutter/material.dart';
import 'package:flutter_demo/presentation/widgets/leftmiddleright.dart';

final List<Map<String, dynamic>> personalInformationList = [
  {'title': '头像', 'icon': Icons.arrow_forward_ios, 'content': ''},
  {'title': '个人资料', 'icon': Icons.arrow_forward_ios, 'content': 'ycr222222222222'},
  {'title': '设置', 'icon': Icons.arrow_forward_ios, 'content': 'ycr222222222222'},
  {'title': '我的二维码', 'icon': Icons.arrow_forward_ios, 'content': 'Icon(Icons.qr_code_2_outlined)'},
];

class PersonalInformation extends StatelessWidget {
  const PersonalInformation({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('个人资料'),
        // 实现居中
        centerTitle: true,
        // 设置标题颜色
        titleTextStyle: const TextStyle(color: Color.fromARGB(136, 22, 20, 20), fontSize: 18),
      ),
      body: Column(
        children: [
          ...personalInformationList.map(
            (item) => LeftMiddleRight(title: item['title'], icon: item['icon'], content: item['content']),
          ),
          SizedBox(height: 10),
          LeftMiddleRight(title: '来点铃声', icon: Icons.arrow_forward_ios, content: '背景声音'),
        ],
      ),
    );
  }
}
