import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'workExperienceAnimated.dart';
import 'workExperienceSection.dart';

class My_most_important_work extends StatelessWidget {
  const My_most_important_work({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> projects = [
      {
        "title": "WeatherPro",
        "description":
            "WeatherPro is a reliable and comprehensive weather application that provides detailed and high-quality weather information for locations around the world. The app offers alerts for severe weather conditions and allows users to add their favorite locations.",
        "image": "assets/image/news_icon.png",
        "date": "2022-1-3",
      },
      {
        "title": "Local News Application",
        "description":
            "Developed a news app that showcases real-time articles and integrated push notifications via Firebase Cloud Messaging.",
        "image": "assets/image/news_icon.png",
        "date": "2022-12-14",
      },
      {
        "title": "E-commerce Store Application",
        "description":
            "Developed a comprehensive mobile store app featuring product management, a shopping cart, and integration with payment gateways.",
        "image": "assets/image/shopping.png",
        "date": "2022-1-15",
      },
      {
        "title": "Inheritance Distribution Application",
        "description":
            "Created an app to compute and distribute inheritance shares according to legal rules.",
        "image": "assets/image/mreth.png",
        "date": "2022-12-14",
      },
      {
        "title": "The Purebred Horse Immunity",
        "description":
            "Built a platform for horse care management in the UAE, incorporating auction systems, bookings, and veterinary services.",
        "image": "assets/image/horse.png",
        "date": "2023-5-10",
      },
      {
        "title": "Equine Care Companion",
        "description":
            "Equine Care Companion is a groundbreaking veterinary application designed to enhance the care of purebred horses in the UAE. It provides veterinarians with real-time notifications, consultation management, and chat features.",
        "image": "assets/image/vecteezy_veterinarian-icon.png",
        "date": "2023-5-10",
      },
      {
        "title": "DocBook",
        "description":
            "DocBook is a comprehensive medical application that simplifies the healthcare experience for patients by browsing doctors and booking appointments.",
        "image": "assets/image/doctorBook.png",
        "date": "2024-10-14",
      },
    ];

    return ScreenUtil().screenWidth < 600
        ? WorkExperienceAnimated(
            projects: projects,
          )
        : WorkExperienceSection(
            projects: projects,
          );
  }
}
