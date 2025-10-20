import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'PortfolioPageMobile.dart';
import 'PortfolioPageWeb.dart';

class My_most_important_projects extends StatelessWidget {
  const My_most_important_projects({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ScreenUtil().screenWidth < 600
        ? PortfolioPageMobile()
        : AnimatedWebProjects();
  }
}
