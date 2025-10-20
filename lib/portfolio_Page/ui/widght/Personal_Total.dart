import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'personal_Name.dart';
import 'personal_data.dart';
import 'personal_photo.dart';

class Personal_Total extends StatelessWidget {
  const Personal_Total({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ScreenUtil().screenWidth < 600
        ? Row(
            children: [
              Personal_photo(),
              SizedBox(
                width: 10.w,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Personal_Name(),
                  SizedBox(height: 10.h),
                  Personal_data(),
                ],
              ),
            ],
          )
        : Padding(
            padding: EdgeInsets.symmetric(horizontal: 200.w),
            child: Container(
              width: 2000.w,
              height: 750.h,

              // alignment: Alignment.centerLeft,
              child: Stack(
                children: [
                  Container(
                    width: 2000.w,
                    height: 750.h,
                    // color: Colors.amber,//
                  ),
                  Personal_photo(),
                  Positioned(
                    left: 180.w,
                    top: 10.h,
                    child: Container(
                      width: 92.w,
                      height: 180.h,
                      decoration: BoxDecoration(
                          image: DecorationImage(
                              image: AssetImage("assets/image/Arrow.png"),
                              fit: BoxFit.cover)),
                    ),
                  ),
                  Personal_Name(),
                  Personal_data()
                ],
              ),
            ),
          );
  }
}
