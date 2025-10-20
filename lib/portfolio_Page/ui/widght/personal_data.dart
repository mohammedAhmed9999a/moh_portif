import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';

class Personal_data extends StatelessWidget {
  const Personal_data({super.key});

  @override
  Widget build(BuildContext context) {
    // دالة مساعدة لتطبيق الأنيميشن على أي نص
    Widget animatedText(Widget text) {
      return text
          .animate(
            onPlay: (controller) => controller.repeat(max: 3, reverse: true),
          )
          .fadeIn(duration: 700.ms) // تلاشي تدريجي
          .scaleXY(
              begin: 0.95, end: 1.0, curve: Curves.easeInOut); // نبض خفيف للنص
    }

    return ScreenUtil().screenWidth < 600
        ? Container(
            width: 700.w,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                animatedText(
                  Container(
                    width: 600.w,
                    child: Text(
                      "A Flutter Developer",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 50.sp,
                          fontWeight: FontWeight.w400),
                    ),
                  ),
                ),
                SizedBox(height: 10.h),
                animatedText(
                  Container(
                    width: 600.w,
                    child: Text(
                      "Who believes that first impressions matter... ",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 50.sp,
                          fontWeight: FontWeight.w400),
                    ),
                  ),
                ),
                SizedBox(height: 10.h),
                animatedText(
                  Container(
                    width: 600.w,
                    child: Text(
                      "Because if the interface doesn't captivate you, what will?",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 40.sp,
                          fontWeight: FontWeight.w400),
                    ),
                  ),
                ),
              ],
            ),
          )
        : Padding(
            padding: EdgeInsets.only(left: 350.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                animatedText(
                  Container(
                    width: 700.w,
                    child: Text(
                      "A Flutter Developer",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 25.sp,
                          fontWeight: FontWeight.w400),
                    ),
                  ),
                ),
                SizedBox(height: 10.h),
                animatedText(
                  Container(
                    width: 900.w,
                    child: Text(
                      "Who believes that first impressions matter... ",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 20.sp,
                          fontWeight: FontWeight.w400),
                    ),
                  ),
                ),
                SizedBox(height: 30.h),
                animatedText(
                  Container(
                    width: 500.w,
                    child: Text(
                      "Because if the interface doesn't captivate you, what will?",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 20.sp,
                          fontWeight: FontWeight.w400),
                    ),
                  ),
                ),
              ],
            ),
          );
  }
}
