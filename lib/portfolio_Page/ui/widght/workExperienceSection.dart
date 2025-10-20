import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:visibility_detector/visibility_detector.dart';

class WorkExperienceSection extends StatelessWidget {
  final List<Map<String, dynamic>> projects;

  const WorkExperienceSection({super.key, required this.projects});

  @override
  Widget build(BuildContext context) {
    final screenWidth = ScreenUtil().screenWidth;

    int crossAxisCount = screenWidth > 1600 ? 3 : 2;

    return Container(
      width: screenWidth,
      padding: EdgeInsets.symmetric(horizontal: 50.w, vertical: 100.h),
      child: Stack(
        children: [
          // الخلفية البنفسجية
          Positioned(
            right: -400.w,
            top: 0,
            child: Container(
              height: 2500.h,
              width: 2500.w,
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  colors: [
                    const Color(0xff763CAC).withOpacity(0.35),
                    const Color(0xff320F85).withOpacity(0.05),
                  ],
                ),
                borderRadius: BorderRadius.circular(1000),
              ),
            ),
          ),

          // المحتوى الرئيسي
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // العنوان الرئيسي
              Center(
                child: Text(
                  "Work Experience",
                  style: TextStyle(
                    fontSize: 42.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              )
                  .animate()
                  .fadeIn(duration: 800.ms)
                  .slideY(begin: -0.3, curve: Curves.easeOut),

              SizedBox(height: 60.h),

              // الشبكة التي تحتوي البطاقات
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 25.w,
                  mainAxisSpacing: 25.h,
                  childAspectRatio: screenWidth > 1000 ? 3.8 : 3.2,
                ),
                itemCount: projects.length,
                itemBuilder: (context, index) {
                  final project = projects[index];
                  return _AnimatedProjectCard(
                    project: project,
                    delay: Duration(milliseconds: 200 * index),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AnimatedProjectCard extends StatefulWidget {
  final Map<String, dynamic> project;
  final Duration delay;

  const _AnimatedProjectCard(
      {required this.project, this.delay = Duration.zero});

  @override
  State<_AnimatedProjectCard> createState() => _AnimatedProjectCardState();
}

class _AnimatedProjectCardState extends State<_AnimatedProjectCard> {
  bool _isHovered = false;
  bool _isVisible = false;

  void _showCard() {
    if (!_isVisible) {
      setState(() => _isVisible = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: Key(widget.project["title"]),
      onVisibilityChanged: (info) {
        if (info.visibleFraction > 0.1) {
          Future.delayed(widget.delay, _showCard);
        }
      },
      child: MouseRegion(
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        cursor: SystemMouseCursors.click,
        child: _isVisible
            ? _buildCard()
                .animate()
                .fadeIn(duration: 500.ms)
                .slideY(begin: 0.2, duration: 600.ms)
                .scale(
                    begin: const Offset(0.95, 0.95),
                    end: Offset(1, 1),
                    duration: 400.ms)
                .blurXY(begin: 8, end: 0, duration: 500.ms)
                .elevation(begin: 0, end: 8, duration: 300.ms)
            : const SizedBox.shrink(),
      ),
    );
  }

  Widget _buildCard() {
    final project = widget.project;
    return AnimatedScale(
      scale: _isHovered ? 1.05 : 1.0,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: _isHovered
              ? const LinearGradient(
                  colors: [Color(0xff38126D), Color(0xff763CAC)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : const LinearGradient(
                  colors: [
                    Color(0xff130428),
                    Color(0xff251043),
                    Color(0xff38126D),
                    Color(0xff261045),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(_isHovered ? 0.6 : 0.4),
              blurRadius: _isHovered ? 20 : 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius:
                  const BorderRadius.horizontal(left: Radius.circular(20)),
              child: Image.asset(
                project["image"],
                width: 180.w,
                height: double.infinity,
                fit: BoxFit.cover,
              ).animate().shimmer(duration: 1200.ms),
            ),
            SizedBox(width: 15.w),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 10.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text(
                      project["title"],
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 26.sp,
                      ),
                    ),
                    Text(
                      project["description"],
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.7),
                        fontSize: 16.sp,
                        height: 1.3,
                      ),
                    ),
                    Row(
                      children: [
                        const Icon(Icons.access_time,
                            color: Colors.white70, size: 16),
                        SizedBox(width: 8.w),
                        Text(
                          project["date"],
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 14.sp,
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
}
