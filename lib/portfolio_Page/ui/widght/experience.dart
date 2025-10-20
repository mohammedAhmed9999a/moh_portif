import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';

class Experience extends StatelessWidget {
  const Experience({super.key});

  @override
  Widget build(BuildContext context) {
    Widget animatedText(Widget text) {
      return text
              .animate(
                onPlay: (controller) => controller.forward(),
              )
              // ظهور تدريجي
              .fadeIn(duration: 800.ms)
              // انزلاق خفيف من الأسفل
              .slide(
                  begin: const Offset(0, 0.5),
                  end: Offset.zero,
                  curve: Curves.easeOut)
              // نبض خفيف للنص
              .scaleXY(begin: 0.95, end: 1.05, curve: Curves.easeInOut)
              .then()
              .scaleXY(begin: 0.95, end: 1.05, curve: Curves.easeInOut)
              .then()
          // توهج لوني متدرج

          ;
    }

    return Container(
      width: 1200.w,
      alignment: Alignment.center,
      child: animatedText(
        const Text(
          "A self-taught Flutter Developer and freelancer with over 3 years of industry experience. I have worked on a variety of projects across different industries, making meaningful and delightful digital products that create an equilibrium between user needs and business goals.",
          style: TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w300,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
