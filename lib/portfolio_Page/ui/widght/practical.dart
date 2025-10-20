import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';

class Practical extends StatelessWidget {
  const Practical({super.key});

  @override
  Widget build(BuildContext context) {
    Widget animatedText(Widget text) {
      return text
          .animate(
            onPlay: (controller) => controller.forward(),
          )
          .fadeIn(duration: 700.ms) // ظهور تدريجي
          .slide(
              begin: const Offset(0, 0.5),
              end: Offset.zero,
              curve: Curves.easeOut) // من الأسفل
          .scaleXY(begin: 0.8, end: 1.1, curve: Curves.easeInOut) // تكبير سريع
          .then() // العودة إلى الحجم الطبيعي
          .scaleXY(begin: 1.1, end: 1.0, curve: Curves.bounceOut)
          .then();
    }

    return Container(
      width: 1200.w,
      alignment: Alignment.center,
      child: animatedText(
        const Text(
          "I'm a Software Engineer, where I leverage my expertise in developing high-performance and innovative applications.",
          style: TextStyle(
              color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
