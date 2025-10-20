import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';

class Communication_means extends StatelessWidget {
  const Communication_means({super.key});

  void _launchURL(String url) async {
    final uri = Uri.parse(url.startsWith('http') ? url : 'https://$url');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = ScreenUtil().screenWidth < 600;
    final horizontalPadding = isMobile ? 100.w : 200.w;
    final iconRadius = isMobile ? 30.0 : 35.0;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Contact\n\n",
            style: TextStyle(color: Colors.white, fontSize: 18),
          )
              .animate()
              .fadeIn(duration: 500.ms)
              .slideY(begin: -0.2)
              .scale(begin: const Offset(0.95, 0.95), end: Offset(1, 1))
              .blurXY(begin: 8, end: 0)
              .elevation(begin: 0, end: 6),
          Text(
            "I'm currently looking to join a cross-functional team that values improving people's lives\nthrough accessible design. or have a project in mind? Let's connect. \n \nmohammedsh99999ahmed@gmail.com",
            style: TextStyle(color: Colors.white, fontSize: 14),
          )
              .animate()
              .fadeIn(duration: 600.ms)
              .slideY(begin: 0.2)
              .scale(begin: const Offset(0.95, 0.95), end: Offset(1, 1))
              .blurXY(begin: 8, end: 0)
              .elevation(begin: 0, end: 6),
          SizedBox(height: 30.h),
          Wrap(
            spacing: 15.w,
            runSpacing: 15.h,
            children: [
              _buildIcon(
                  "assets/image/icons8-facebook-144.png",
                  () => _launchURL(
                      'https://www.facebook.com/profile.php?id=100066685802479'),
                  iconRadius),
              _buildIcon("assets/image/icons8-whatsapp-128.png",
                  () => _launchURL('https://wa.me/963997024104'), iconRadius),
              _buildIcon(
                  "assets/image/icons8-linked-in-144.png",
                  () => _launchURL(
                      'www.linkedin.com/in/mohammed-al-shidat-34ab02288'),
                  iconRadius),
              _buildIcon(
                  "assets/image/icons8-github-144.png",
                  () => _launchURL('https://github.com/Mohammed1998ahmed'),
                  iconRadius),
              _buildIcon(
                  "assets/image/icons8-email-64.png",
                  () => _launchURL('mailto:mohammedsh99999ahmed@gmail.com'),
                  iconRadius),
            ],
          )
              .animate()
              .fadeIn(duration: 700.ms)
              .slideY(begin: 0.3)
              .scale(begin: const Offset(0.9, 0.9), end: Offset(1, 1))
              .blurXY(begin: 6, end: 0)
              .elevation(begin: 0, end: 8),
        ],
      ),
    );
  }

  Widget _buildIcon(String assetPath, VoidCallback onTap, double radius) {
    return GestureDetector(
      onTap: onTap,
      child: CircleAvatar(
        radius: radius,
        backgroundColor: const Color(0xff251C31),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            decoration: BoxDecoration(
              image: DecorationImage(image: AssetImage(assetPath)),
            ),
          ).animate().shimmer(duration: 1200.ms),
        ),
      ),
    );
  }
}
