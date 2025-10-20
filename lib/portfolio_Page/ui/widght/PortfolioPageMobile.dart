import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:visibility_detector/visibility_detector.dart';

class PortfolioPageMobile extends StatefulWidget {
  const PortfolioPageMobile({super.key});

  @override
  State<PortfolioPageMobile> createState() => _PortfolioPageMobileState();
}

class _PortfolioPageMobileState extends State<PortfolioPageMobile> {
  final Map<String, bool> _visibleMap = {};

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          _buildProjectSection(
            id: "news",
            title: "World News Hub",
            description:
                "World News Hub is a comprehensive news application that provides users with the latest news from around the world. The app offers a wide range of news categories, including sports, world news, science news, and updates about scientists and their discoveries. Users can also search for both global and local news stories, making it a versatile tool for staying informed.",
            image: "assets/image/newsApp.png",
            isReversed: false,
          ),
          _buildProjectSection(
            id: "weather",
            title: "WeatherPro",
            description:
                "WeatherPro is a comprehensive weather application that provides accurate weather forecasts worldwide. The app utilizes the OpenWeatherMap API to deliver real-time weather data, including temperature, humidity, wind speed, and precipitation.",
            image: "assets/image/weather1.png",
            isReversed: true,
          ),
          _buildProjectSection(
            id: "estate",
            title: "Smart Estate",
            description:
                "Our project aims to facilitate the inheritance distribution process among family members in a transparent and fair manner according to Islamic Sharia and Syrian law. The app automatically distributes inheritance fairly and efficiently.",
            image: "assets/image/smart.jpg",
            isReversed: false,
          ),
          _buildProjectSection(
            id: "equine",
            title: "Equine Care Companion",
            description:
                "Equine Care Companion is a veterinary app for purebred horses in the UAE. It allows veterinarians to manage consultations, communicate with clients, and store case history efficiently.",
            image: "assets/image/p2.png",
            isReversed: true,
          ),
          _buildProjectSection(
            id: "noble",
            title: "Noble Horse",
            description:
                "Noble Horse is a comprehensive equestrian platform offering club booking, auctions, and veterinary care. Users can book trainers, join auctions, and consult with vets seamlessly.",
            image: "assets/image/p1.png",
            isReversed: false,
          ),
          _buildProjectSection(
            id: "docbook",
            title: "DocBook",
            description:
                "DocBook is a complete medical appointment system allowing users to browse doctors, book appointments, and manage consultations efficiently with a smooth UI experience.",
            image: "assets/image/DocBook.png",
            isReversed: true,
          ),
          SizedBox(height: 100.h),
        ],
      ),
    );
  }

  Widget _buildProjectSection({
    required String id,
    required String title,
    required String description,
    required String image,
    required bool isReversed,
  }) {
    final isVisible = _visibleMap[id] ?? false;

    return VisibilityDetector(
      key: Key(id),
      onVisibilityChanged: (info) {
        if (info.visibleFraction > 0.3 && !_visibleMap.containsKey(id)) {
          setState(() {
            _visibleMap[id] = true;
          });
        }
      },
      child: Container(
        width: ScreenUtil().screenWidth,
        height: 1000.h,
        margin: EdgeInsets.only(bottom: 150.h),
        child: Stack(
          children: [
            _buildBackground(isReversed),
            _buildAnimatedImage(image, isReversed, isVisible),
            _buildAnimatedText(description, isReversed, isVisible),
            _buildAnimatedTitle(title, isReversed, isVisible),
          ],
        ),
      ),
    );
  }

  Widget _buildAnimatedImage(String image, bool isReversed, bool isVisible) {
    final widget = Positioned(
      left: isReversed ? 600.w : 100.w,
      child: Container(
        width: 800.w,
        height: 900.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          image: DecorationImage(image: AssetImage(image), fit: BoxFit.contain),
        ),
      ),
    );

    return isVisible
        ? widget.animate().fadeIn(duration: 800.ms).slide(
              begin: isReversed ? const Offset(0.5, 0) : const Offset(-0.5, 0),
              end: Offset.zero,
              duration: 800.ms,
              curve: Curves.easeOut,
            )
        : widget;
  }

  Widget _buildAnimatedText(
      String description, bool isReversed, bool isVisible) {
    final widget = Positioned(
      left: isReversed ? 100.w : 650.w,
      top: 450.h,
      child: Container(
        width: 670.w,
        height: 470.h,
        child: Stack(
          children: [
            BackdropFilter(filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4)),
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
                    style: TextStyle(color: Colors.white, fontSize: 35.sp),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );

    return isVisible
        ? widget.animate().fadeIn(duration: 900.ms).slide(
              begin: isReversed ? const Offset(-0.5, 0) : const Offset(0.5, 0),
              end: Offset.zero,
              duration: 900.ms,
              curve: Curves.easeOut,
            )
        : widget;
  }

  Widget _buildAnimatedTitle(String title, bool isReversed, bool isVisible) {
    final widget = Positioned(
      left: isReversed ? 140.w : 1000.w,
      top: 100.h,
      child: Container(
        width: 450.w,
        height: 150.h,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                "Featured Project",
                style: const TextStyle(fontSize: 12, color: Color(0xff9857D3)),
              ),
            ),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );

    return isVisible
        ? widget.animate().fadeIn(duration: 1000.ms).slide(
              begin: const Offset(0, -0.3),
              end: Offset.zero,
              duration: 1000.ms,
              curve: Curves.easeOut,
            )
        : widget;
  }

  Widget _buildBackground(bool isReversed) {
    return Stack(
      children: [
        Positioned(
          left: isReversed ? 800.w : 200.w,
          top: 10.h,
          child: Container(
            height: 800.h,
            width: 600.w,
            decoration: BoxDecoration(
              gradient: RadialGradient(
                colors: [
                  const Color(0xff763CAC),
                  const Color(0xff320F85).withAlpha(10),
                ],
              ),
              borderRadius: BorderRadius.circular(1000),
            ),
          ),
        ),
        Positioned(
          left: isReversed ? 150.w : 700.w,
          top: 10.h,
          child: Container(
            height: 900.h,
            width: 700.w,
            decoration: BoxDecoration(
              gradient: RadialGradient(
                colors: [
                  const Color(0xff763CAC),
                  const Color(0xff320F85).withAlpha(10),
                ],
              ),
              borderRadius: BorderRadius.circular(1000),
            ),
          ),
        ),
      ],
    );
  }
}
