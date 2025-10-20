import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:visibility_detector/visibility_detector.dart';

class WorkExperienceAnimated extends StatelessWidget {
  final List<Map<String, dynamic>> projects;

  const WorkExperienceAnimated({super.key, required this.projects});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: ScreenUtil().screenWidth,
      height: 3500.h,
      child: Stack(
        children: [
          // الخلفية البنفسجية الدائرية
          Positioned(
            left: 550.w,
            child: Center(
              child: Container(
                height: 3100.h,
                width: 3500.w,
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    colors: [
                      const Color(0xff763CAC),
                      const Color(0xff320F85).withOpacity(0.08),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(1000),
                ),
              ),
            ),
          ),

          // العنوان
          Positioned(
            left: 500.w,
            child: Container(
              alignment: Alignment.center,
              child: Text(
                "Work Experience",
                style: TextStyle(fontSize: 70.sp, color: Colors.white),
              ),
            ),
          ),

          // القائمة الرئيسية للمشاريع
          Positioned(
            left: 20.w,
            top: 120.h,
            child: SizedBox(
              width: 1400.w,
              height: 3500.h,
              child: ListView.builder(
                physics: const NeverScrollableScrollPhysics(),
                itemCount: projects.length,
                itemBuilder: (context, index) {
                  final project = projects[index];
                  return _AnimatedProjectCard(project: project, index: index);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AnimatedProjectCard extends StatefulWidget {
  final Map<String, dynamic> project;
  final int index;

  const _AnimatedProjectCard({required this.project, required this.index});

  @override
  State<_AnimatedProjectCard> createState() => _AnimatedProjectCardState();
}

class _AnimatedProjectCardState extends State<_AnimatedProjectCard> {
  bool _isVisible = false;

  void _showCard() {
    if (!_isVisible) {
      setState(() => _isVisible = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: Key(widget.index.toString()),
      onVisibilityChanged: (visibilityInfo) {
        if (visibilityInfo.visibleFraction > 0.1) {
          _showCard();
        }
      },
      child: GestureDetector(
        onTap: _showCard,
        child: _isVisible
            ? _buildProjectCard()
                .animate(
                  delay: (100 * widget.index).ms,
                )
                .fadeIn(duration: 500.ms)
                .slideY(begin: 0.2, duration: 600.ms)
                .scale(
                    begin: const Offset(0.95, 0.95),
                    end: Offset(1, 1),
                    duration: 400.ms)
                .blurXY(begin: 8, end: 0, duration: 500.ms)
                .elevation(begin: 0, end: 8, duration: 300.ms)
            : _buildPlaceholderCard(),
      ),
    );
  }

  Widget _buildProjectCard() {
    final project = widget.project;
    return Padding(
      padding: EdgeInsets.only(bottom: 40.h),
      child: Container(
        width: 2000.w,
        height: 420.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          gradient: const LinearGradient(
            colors: [
              Color(0xff130428),
              Color(0xff251043),
              Color(0xff38126D),
              Color(0xff261045),
              Color(0xff190634),
            ],
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 300.w,
              height: 300.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10.0),
                image: DecorationImage(
                  image: AssetImage(project["image"]),
                  fit: BoxFit.cover,
                ),
              ),
            ).animate().shimmer(duration: 1200.ms),
            SizedBox(width: 20.w),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text(
                      project["title"],
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 50.sp,
                      ),
                    ),
                    Text(
                      "Description: ${project["description"]}",
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.5),
                        fontWeight: FontWeight.bold,
                        fontSize: 35.sp,
                      ),
                    ),
                    Row(
                      children: [
                        const Icon(
                          Icons.access_time,
                          color: Colors.white,
                        ),
                        SizedBox(width: 20.w),
                        Text(
                          project["date"],
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 45.sp,
                          ),
                        ),
                      ],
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

  Widget _buildPlaceholderCard() {
    return Padding(
      padding: EdgeInsets.only(bottom: 40.h),
      child: Container(
        width: 2000.w,
        height: 420.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: Colors.white.withOpacity(0.05),
          border: Border.all(color: Colors.white24),
        ),
        child: Center(
          child: Icon(
            Icons.visibility,
            color: Colors.white38,
            size: 50.sp,
          ),
        ),
      ),
    );
  }
}
