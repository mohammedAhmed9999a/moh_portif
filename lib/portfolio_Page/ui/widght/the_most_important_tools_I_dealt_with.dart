import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class The_most_important_tools_I_dealt_with extends StatelessWidget {
  const The_most_important_tools_I_dealt_with({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ScreenUtil().screenWidth < 600
        ? Padding(
            padding: EdgeInsets.symmetric(horizontal: 70.sp),
            child: Container(
              width: 1500.w,
              height: 750.h,
              child: Column(
                children: [
                  Container(
                    // width: 500.w,
                    child: RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text:
                                'I\'m currently seeking to join a cross-functional team as a Flutter Developer',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 45.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextSpan(
                            text:
                                ' where I can leverage my expertise in creating high-performance',
                            style: TextStyle(
                              color: Color(0xff7127BA),
                              fontSize: 45.sp,
                            ),
                          ),
                          TextSpan(
                            text: ' user-friendly applications',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 45.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  Container(
                    child: Text(
                      "My goal is to contribute to projects that enhance people's lives through accessible and intuitive design.",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 40.sp,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 60.h,
                  ),
                  Container(
                    width: 700.w,
                    height: 300.h,
                    alignment: Alignment.center,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: CircleAvatar(
                            radius: 30,
                            backgroundColor: Color(0xff251C31),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                decoration: BoxDecoration(
                                    image: DecorationImage(
                                        image: AssetImage(
                                            "assets/image/flutter.png"))),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 15.w,
                        ),
                        Expanded(
                          child: CircleAvatar(
                            radius: 30,
                            backgroundColor: Color(0xff251C31),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                decoration: BoxDecoration(
                                    image: DecorationImage(
                                        image: AssetImage(
                                            "assets/image/icons8-github-64.png"))),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 15.w,
                        ),
                        Expanded(
                          child: CircleAvatar(
                            radius: 30,
                            backgroundColor: Color(0xff251C31),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                decoration: BoxDecoration(
                                    image: DecorationImage(
                                        image: AssetImage(
                                            "assets/image/icons8-dart-96.png"))),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 15.w,
                        ),
                        Expanded(
                          child: CircleAvatar(
                            radius: 30,
                            backgroundColor: Color(0xff251C31),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                decoration: BoxDecoration(
                                    image: DecorationImage(
                                        image: AssetImage(
                                            "assets/image/icons8-firebase-a-google's-mobile-platform-that-helps-you-quickly-develop-high-quality-apps-96.png"))),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          )
        : Container(
            width: 900.w,
            height: 750.h,
            child: Column(
              children: [
                Container(
                  // width: 500.w,
                  child: RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text:
                              'I\'m currently seeking to join a cross-functional team as a Flutter Developer',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextSpan(
                          text:
                              ' where I can leverage my expertise in creating high-performance',
                          style: TextStyle(
                            color: Color(0xff7127BA),
                            fontSize: 19,
                          ),
                        ),
                        TextSpan(
                          text: ' user-friendly applications',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: 35.h,
                ),
                Container(
                  child: Text(
                    "My goal is to contribute to projects that enhance people's lives through accessible and intuitive design.",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                    ),
                  ),
                ),
                SizedBox(
                  height: 60.h,
                ),
                Container(
                  width: 500.w,
                  height: 200.h,
                  alignment: Alignment.center,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: CircleAvatar(
                          radius: 35,
                          backgroundColor: Color(0xff251C31),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              decoration: BoxDecoration(
                                  image: DecorationImage(
                                      image: AssetImage(
                                          "assets/image/flutter.png"))),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: CircleAvatar(
                          radius: 35,
                          backgroundColor: Color(0xff251C31),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              decoration: BoxDecoration(
                                  image: DecorationImage(
                                      image: AssetImage(
                                          "assets/image/icons8-github-64.png"))),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: CircleAvatar(
                          radius: 35,
                          backgroundColor: Color(0xff251C31),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              decoration: BoxDecoration(
                                  image: DecorationImage(
                                      image: AssetImage(
                                          "assets/image/icons8-dart-96.png"))),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: CircleAvatar(
                          radius: 35,
                          backgroundColor: Color(0xff251C31),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              decoration: BoxDecoration(
                                  image: DecorationImage(
                                      image: AssetImage(
                                          "assets/image/icons8-firebase-a-google's-mobile-platform-that-helps-you-quickly-develop-high-quality-apps-96.png"))),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
  }
}
