import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';

class Personal_Name extends StatelessWidget {
  const Personal_Name({super.key});

  @override
  Widget build(BuildContext context) {
    // دالة مساعدة لتطبيق الأنيميشن على أي RichText
    Widget animatedText(RichText text) {
      return text
          .animate(
            onPlay: (controller) => controller.repeat(reverse: true),
          )
          .fade(duration: 1200.ms) // تلاشي تدريجي
          .slide(
              begin: const Offset(0, 0.2),
              end: Offset.zero,
              curve: Curves.easeOut) // تحريك من الأسفل للأعلى
          .scaleXY(begin: 0.95, end: 1.0, curve: Curves.easeOut); // تكبير خفيف
    }

    return ScreenUtil().screenWidth < 600
        ? Container(
            width: 900.w,
            height: 120.h,
            child: Container(
              width: 1000.w,
              child: animatedText(
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'Hello! I Am',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 60.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextSpan(
                        text: ' Mohammed Ahmed Al shahadat',
                        style: TextStyle(
                          color: const Color(0xff7127BA),
                          fontSize: 60.sp,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          )
        : Positioned(
            left: 200.w,
            top: 0.h,
            child: Container(
              width: 1100.w,
              child: animatedText(
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'Hello! I Am',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 30.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextSpan(
                        text: ' Mohammed Ahmed Al shahadat',
                        style: TextStyle(
                          color: const Color(0xff7127BA),
                          fontSize: 30.sp,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
  }
}
