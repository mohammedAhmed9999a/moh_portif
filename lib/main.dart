import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'portfolio_Page/PortfolioPage.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(1440, 2560),
      minTextAdapt: true,
      splitScreenMode: true,
      // Use builder only if you need to use library outside ScreenUtilInit context
      builder: (_, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Mohmmed Portfolio',
          // You can use the library anywhere in the app even in theme
          theme: ThemeData(
            primarySwatch: Colors.blue,
            textTheme: Typography.englishLike2018.apply(fontSizeFactor: 1.sp),
          ),
          home: child,
        );
      },
      child: PortfolioPage(),
    );
  }
}

// class ScrollAnimatedList extends StatefulWidget {
//   @override
//   _ScrollAnimatedListState createState() => _ScrollAnimatedListState();
// }

// class _ScrollAnimatedListState extends State<ScrollAnimatedList> {
//   final ScrollController _scrollController = ScrollController();
//   final List<bool> _visibleItems = List.generate(10, (_) => false);

//   @override
//   void initState() {
//     super.initState();
//     _scrollController.addListener(_onScroll);
//   }

//   void _onScroll() {
//     for (int i = 0; i < _visibleItems.length; i++) {
//       final itemOffset = i * 150.0;
//       if (_scrollController.offset > itemOffset - 600) {
//         setState(() {
//           _visibleItems[i] = true;
//         });
//       }
//     }
//   }

//   Widget buildAnimatedItem(int index) {
//     final direction = index % 3 == 0
//         ? Offset(-1, 0) // من اليسار
//         : index % 3 == 1
//             ? Offset(1, 0) // من اليمين
//             : Offset(0, -10); // من الأسفل

//     return Container(
//       height: 120,
//       margin: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
//       decoration: BoxDecoration(
//         color: Colors.indigo,
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Center(
//         child: Text(
//           'Project ${index + 1}',
//           style: TextStyle(color: Colors.white, fontSize: 20),
//         ),
//       ),
//     )
//         .animate(
//           target: _visibleItems[index] ? 1 : 0,
//         )
//         .slide(begin: direction, duration: 1000.ms)
//         .fadeIn(duration: 500.ms);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Portfolio')),
//       body: ListView.builder(
//         controller: _scrollController,
//         itemCount: _visibleItems.length,
//         itemBuilder: (context, index) => buildAnimatedItem(index),
//       ),
//     );
//   }
// }
