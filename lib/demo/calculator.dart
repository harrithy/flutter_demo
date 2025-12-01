// 导入 Material 库
import 'package:flutter/material.dart';

void main() {
  // 入口
  runApp(const Harrio());
}

// 重写 继承 StatelessWidget
class Harrio extends StatelessWidget {
  // 构造函数 key参数是否有值取决于是否需要在树中唯一标识该组件，
  // 如果组件在树中是唯一的，那么可以传递一个Key对象作为key参数
  const Harrio({super.key});
  // 重写 build 方法
  @override
  // widget 的主要工作是提供一个 build() 方法来描述如何构建 UI 界面
  Widget build(BuildContext context) {
    // MaterialApp 是Material 库中提供的 Flutter APP 框架，通过它可以设置应用的名称、主题、语言、首页及路由列表等。MaterialApp也是一个 widget。
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      // 首页,也是一个widget
      home: MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

// 重写 继承 StatefulWidget
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;
  // 重写 createState 方法 创建状态对象
  @override
  _MyHomePageState createState() => _MyHomePageState();
  // 此类没有 build 方法，因为它是一个状态类，用于管理状态和更新 UI。
  // build 方法是在状态类中定义的，用于构建 widget 树。
}

// 继承 State 类
class _MyHomePageState extends State<MyHomePage> {
  // 定义一个计数器变量
  int _counter = 0;
  // 定义一个方法，用于增加计数器的值
  void _incrementCounter() {
    // 调用 setState 方法，通知 Flutter 框架状态发生了改变，需要重新构建 widget 树。
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Scaffold 是 Material 库中提供的一个 widget，用于构建应用的基本布局结构。
    // 它包含了应用的顶部导航栏、底部导航栏、抽屉菜单、浮动操作按钮等。
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter'
              ' times',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            TextButton(onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) {
                return NewRoute();
              }));
            }, child: Text('New Route')),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}

class NewRoute extends StatelessWidget {
  const NewRoute({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text('New Route'),), body: Center(child: Text('New Route'),),);
  }
}