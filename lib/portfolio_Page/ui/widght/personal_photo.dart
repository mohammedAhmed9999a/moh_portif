import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';

class Personal_photo extends StatelessWidget {
  const Personal_photo({super.key});

  @override
  Widget build(BuildContext context) {
    // دالة لتطبيق الانيميشن ثلاث مرات ثم التوقف
    Widget animatedPhoto(Widget photo) {
      return photo
          .animate(
            autoPlay: true,
          )
          .fadeIn(duration: 1000.ms)
          .scaleXY(begin: 0.9, end: 1.0, curve: Curves.easeInOut)
          .rotate(begin: -0.02, end: 0.02, curve: Curves.easeInOut)
          .then() // نعيد الحركة لتكرارها
          .scaleXY(begin: 0.9, end: 1.0, curve: Curves.easeInOut)
          .rotate(begin: -0.02, end: 0.02, curve: Curves.easeInOut)
          .then()
          .scaleXY(begin: 0.9, end: 1.0, curve: Curves.easeInOut)
          .rotate(begin: -0.02, end: 0.02, curve: Curves.easeInOut);
    }

    return ScreenUtil().screenWidth < 600
        ? Container(
            width: 500.w,
            height: 750.h,
            child: Container(
              width: 500.w,
              height: 760.h,
              alignment: Alignment.centerLeft,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(200),
                gradient: RadialGradient(colors: [
                  Color(0xffffffff),
                  Color(0xff763CAC),
                  Color(0xff320F85).withOpacity(0.53),
                  Color(0xff1A0B2E).withOpacity(0.83)
                ]),
              ),
              child: Center(
                child: animatedPhoto(
                  Container(
                    width: 500.w,
                    height: 700.h,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(360),
                        image: DecorationImage(
                            image: AssetImage("assets/image/moh100.png"),
                            fit: BoxFit.contain)),
                  ),
                ),
              ),
            ),
          )
        : Container(
            width: 400.w,
            height: 760.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(2000),
              gradient: RadialGradient(colors: [
                Color(0xffffffff),
                Color(0xff763CAC),
                Color(0xff320F85).withOpacity(0.53),
                Color(0xff1A0B2E).withOpacity(0.83)
              ]),
            ),
            child: Center(
              child: animatedPhoto(
                Container(
                  width: 400.w,
                  height: 760.h,
                  alignment: Alignment.topCenter,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(560),
                      image: DecorationImage(
                          image: AssetImage("assets/image/moh100.png"),
                          fit: BoxFit.contain)),
                ),
              ),
            ),
          );
  }
}
