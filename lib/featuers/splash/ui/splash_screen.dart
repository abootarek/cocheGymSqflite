
import 'dart:async';

import 'package:fitness_time/core/helper/navigation.dart';
import 'package:fitness_time/core/helper/sixe_box.dart';
import 'package:fitness_time/core/routing/routers_app.dart';
import 'package:fitness_time/core/theming/colors.dart';
import 'package:fitness_time/core/theming/style_app.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );

    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);

    _controller.forward();

    _navigate();
  }

  void _navigate() {
    Timer(const Duration(seconds: 2), () {
      context.pushNamed(Routes.loginScreen);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: ColorsApp.whiteColor,
        body: FadeTransition(
          opacity: _animation,
          child: Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ClipRRect(
                  clipBehavior: Clip.antiAlias,
                  borderRadius: BorderRadius.circular(100),
                  child: Image.asset(
                    alignment: Alignment.center,
                    'assets/images/image.jpg',
                    height: 200,
                    width: 200,
                  ),
                ),
                verticalSpace(20),
                Text.rich(TextSpan(
                    text: 'Fitness',
                    style: TextStyles.font28RedBold,
                    children: <TextSpan>[
                      TextSpan(
                        text: 'Time',
                        style: TextStyles.font28DarkBlackSemiBold,
                      )
                    ])),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
