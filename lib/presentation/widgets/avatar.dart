// 头像组件
import 'package:flutter/material.dart';

class Avatar extends StatelessWidget {
  // 需要接收一个头像图片的 URL
  final String imageUrl;
  // 需要接受头像的大小
  final double size;
  // 需要接受头像的圆角, 可选参数
  final double? borderRadius;

  const Avatar({super.key, required this.imageUrl, required this.size, this.borderRadius});

  @override
  Widget build(BuildContext context) {
    final double radius = borderRadius ?? 0;

    // 统一的占位/错误组件
    Widget buildPlaceholder() {
      return Container(
        width: size,
        height: size,
        color: Colors.grey[300],
        alignment: Alignment.center,
        child: Icon(Icons.person, size: size * 0.6, color: Colors.grey[500]),
      );
    }

    // 如果图片地址为空，直接显示占位图
    if (imageUrl.isEmpty) {
      return ClipRRect(borderRadius: BorderRadius.circular(radius), child: buildPlaceholder());
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: Image.network(
        imageUrl,
        width: size,
        height: size,
        fit: BoxFit.cover,
        // 内存优化：根据显示大小和设备像素比设置缓存大小
        // 防止加载过大的原图占用过多内存
        cacheWidth: (size * MediaQuery.of(context).devicePixelRatio).toInt(),

        // 加载过程中的显示
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return buildPlaceholder();
        },

        // 加载失败时的显示
        errorBuilder: (context, error, stackTrace) => buildPlaceholder(),
      ),
    );
  }
}
