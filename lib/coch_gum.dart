
import 'package:fitness_time/core/routing/app_routing.dart';
import 'package:fitness_time/core/routing/routers_app.dart';
import 'package:fitness_time/core/theming/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CochGum extends StatelessWidget {
  const CochGum({super.key, required this.appRouting});
  final AppRouting appRouting;

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      child: MaterialApp(
        title: 'CochGum',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          scaffoldBackgroundColor: ColorsApp.backGroundWhite,
        ),
        onGenerateRoute: appRouting.generateRoute,
        initialRoute: Routes.splashScreen,
      ),
    );
  }
}
