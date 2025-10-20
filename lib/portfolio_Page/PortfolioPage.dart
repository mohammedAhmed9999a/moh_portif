// ignore_for_file: sized_box_for_whitespace

import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'ui/widght/Communication_means.dart';
import 'ui/widght/My_most_important_projects.dart';
import 'ui/widght/My_most_important_work.dart';
import 'ui/widght/Personal_Total.dart';
import 'ui/widght/automatic_writing.dart';
import 'ui/widght/experience.dart';
import 'ui/widght/practical.dart';
import 'ui/widght/the_most_important_tools_I_dealt_with.dart';

class PortfolioPage extends StatelessWidget {
  const PortfolioPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: ScreenUtil().screenWidth,
        height: ScreenUtil().screenHeight,
        color: const Color(0xff1A0B2E),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                height: 118.h,
              ),
              Personal_Total(),
              //////
              SizedBox(
                height: 30,
              ),
              Container(
                  width: 2500.w,
                  alignment: Alignment.center,
                  child: const TypewriterTextPage()),
              SizedBox(
                height: 10.h,
              ),
              const Practical(),
              SizedBox(
                height: 40.h,
              ),
              Experience(),
              SizedBox(
                height: 40.h,
              ),
              My_most_important_work(),
              SizedBox(
                height: 60.h,
              ),

              The_most_important_tools_I_dealt_with(),
              My_most_important_projects(),
              SizedBox(
                height: 30.h,
              ),
              SizedBox(
                height: 500.h,
              ),
              Communication_means(),
              SizedBox(
                height: 100.h,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
