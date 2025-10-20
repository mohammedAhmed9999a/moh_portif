import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:visibility_detector/visibility_detector.dart';

class AnimatedWebProjects extends StatefulWidget {
  const AnimatedWebProjects({Key? key}) : super(key: key);

  @override
  State<AnimatedWebProjects> createState() => _AnimatedProjectsState();
}

class _AnimatedProjectsState extends State<AnimatedWebProjects> {
  // هذه الخريطة لتتبع العناصر التي ظهرت فعلاً
  final Map<int, bool> _visibleMap = {};

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: List.generate(_projectWidgets.length, (index) {
          final widget = _projectWidgets[index];

          return VisibilityDetector(
            key: Key("project_$index"),
            onVisibilityChanged: (info) {
              if (info.visibleFraction > 0.1 &&
                  !_visibleMap.containsKey(index)) {
                setState(() {
                  _visibleMap[index] = true;
                });
              }
            },
            child: AnimatedOpacity(
              opacity: _visibleMap[index] == true ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 800),
              curve: Curves.easeOut,
              child: Transform.translate(
                offset: _visibleMap[index] == true
                    ? Offset(0, 0)
                    : Offset(0, 80), // نزول خفيف من الأسفل
                child: widget
                    .animate(target: _visibleMap[index] == true ? 1 : 0)
                    .fadeIn(duration: 600.ms)
                    .slideY(begin: 0.2, duration: 800.ms),
              ),
            ),
          );
        }),
      ),
    );
  }

  // هنا ضع كل أقسام المشاريع التي كتبتها
  final List<Widget> _projectWidgets = [
    _ProjectItem(
      image: "assets/image/weather1.png",
      title: "WeatherPro",
      description:
          "WeatherPro is a comprehensive weather application that provides accurate weather forecasts worldwide. The app utilizes the OpenWeatherMap API to deliver real-time weather data, including temperature, humidity, wind speed, and precipitation.",
      isLeft: true,
    ),
    _ProjectItem(
      image: "assets/image/newsApp.png",
      title: "World News Hub",
      description:
          "World News Hub is a comprehensive news application that provides users with the latest news from around the world. The app offers a wide range of news categories, including sports, world news, science news, and updates about scientists and their discoveries. Users can also search for both global and local news stories, making it a versatile tool for staying informed.",
      isLeft: false,
    ),
    _ProjectItem(
      image: "assets/image/smart.jpg",
      title: "Smart Estate",
      description:
          "Our project aims to facilitate the inheritance distribution process among family members in a transparent and fair manner according to Islamic Sharia and Syrian law. The app automatically distributes inheritance fairly and efficiently.",
      isLeft: true,
    ),
    _ProjectItem(
      image: "assets/image/p2.png",
      title: "Equine Care Companion",
      description:
          "Equine Care Companion is a veterinary app for purebred horses in the UAE. It allows veterinarians to manage consultations, communicate with clients, and store case history efficiently.",
      isLeft: false,
    ),
    _ProjectItem(
      image: "assets/image/p1.png",
      title: "Noble Horse",
      description:
          "Noble Horse is a comprehensive equestrian platform offering club booking, auctions, and veterinary care. Users can book trainers, join auctions, and consult with vets seamlessly.",
      isLeft: true,
    ),
    _ProjectItem(
      image: "assets/image/DocBook.png",
      title: "DocBook",
      description:
          "DocBook is a complete medical appointment system allowing users to browse doctors, book appointments, and manage consultations efficiently with a smooth UI experience.",
      isLeft: false,
    ),
  ];
}

//---------------------------//
// تصميم عنصر المشروع الواحد
//---------------------------//
class _ProjectItem extends StatelessWidget {
  final String image;
  final String title;
  final String description;
  final bool isLeft;

  const _ProjectItem({
    required this.image,
    required this.title,
    required this.description,
    required this.isLeft,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 150.h),
      child: Container(
        width: ScreenUtil().screenWidth,
        height: 1000.h,
        child: Stack(
          children: [
            // الخلفية الشعاعية
            Positioned(
              left: isLeft ? 200.w : 800.w,
              top: 10.h,
              child: Container(
                height: 800.h,
                width: 600.w,
                decoration: BoxDecoration(
                  gradient: RadialGradient(colors: [
                    const Color(0xff763CAC),
                    const Color(0xff320F85).withAlpha(10),
                  ]),
                  borderRadius: BorderRadius.circular(1000),
                ),
              ),
            ),

            // صورة المشروع
            Positioned(
              left: isLeft ? 200.w : 700.w,
              child: Container(
                width: 520.w,
                height: 1000.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  image: DecorationImage(
                    image: AssetImage(image),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),

            // صندوق النص
            Positioned(
              left: isLeft ? 650.w : 100.w,
              top: 500.h,
              child: Container(
                width: 670.w,
                height: 470.h,
                child: Stack(
                  children: [
                    BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 4.0, sigmaY: 4.0),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            const Color(0xff693B93).withOpacity(0.13),
                            const Color(0xff693B93).withOpacity(0.5),
                          ],
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: SingleChildScrollView(
                          child: Text(
                            description,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16.sp,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // العنوان
            Positioned(
              left: isLeft ? 1000.w : 440.w,
              top: 100.h,
              child: SizedBox(
                width: 400.w,
                height: 150.h,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Expanded(
                      child: Text(
                        "Featured Project",
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xff9857D3),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
