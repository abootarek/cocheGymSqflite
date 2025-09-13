import 'package:fitness_time/core/helper/sixe_box.dart';
import 'package:fitness_time/core/theming/style_app.dart';
import 'package:fitness_time/featuers/login/widgets/custom_form_field.dart';
import 'package:flutter/material.dart';

class LoginWithUsernamePassScren extends StatelessWidget {
  const LoginWithUsernamePassScren({super.key});

  // Add a GlobalKey to uniquely identify the Form widget.
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 20, // Use a fixed value for simplicity
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomFormField(),
              verticalSpace(40),
              Text('تم انشاء هذا التطبيق بواسطه م / محمد طارق ',
                  style: TextStyles.font18DarkBlack),
            ],
          ),
        ),
      ),
    );
  }
}
