import 'package:fitness_time/core/helper/navigation.dart';
import 'package:fitness_time/core/routing/routers_app.dart';
import 'package:fitness_time/core/theming/style_app.dart';
import 'package:fitness_time/core/widgets/button_app.dart';
import 'package:fitness_time/core/widgets/text_form_field_app.dart';
import 'package:flutter/material.dart';

class CustomFormField extends StatefulWidget {
  const CustomFormField({super.key});

  @override
  State<CustomFormField> createState() => _CustomFormFieldState();
}

class _CustomFormFieldState extends State<CustomFormField> {
  final _formKey = GlobalKey<FormState>();
  bool isPasswordVisible = true;

  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  final String adminUsername = "admin123";
  final String adminPassword = "admin123";

  void login() {
    if (_formKey.currentState!.validate()) {
      if (usernameController.text == adminUsername &&
          passwordController.text == adminPassword) {
        context.pushNamed(Routes.homeScreen);
      } else {
        // Now you can show a more specific error, perhaps just for the password
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(" Incorrect username or password"),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      // Wrap your form fields with the Form widget.
      key: _formKey, // Assign the GlobalKey to the Form.
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Login", style: TextStyles.font28DarkBlackSemiBold),
          const SizedBox(height: 20), // Use SizedBox for spacing
          AppTextFormField(
            controller: usernameController,
            labelText: "Username",
            hintText: "Enter your username",
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter your username';
              }
              return null;
            },
          ),
          SizedBox(height: 20), // Use SizedBox for spacing
          AppTextFormField(
            isObscureText: isPasswordVisible,
            suffixIcon: IconButton(
              onPressed: () {
                setState(() {
                  isPasswordVisible = !isPasswordVisible;
                });
              },
              icon: Icon(
                  isPasswordVisible ? Icons.visibility : Icons.visibility_off),
            ),
            controller: passwordController,
            labelText: "Password",
            hintText: "Enter your password",
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter your password';
              }
              // This is where you can check for the correct password.

              return null;
            },
          ),
          const SizedBox(height: 20), // Use SizedBox for spacing
          AppTextButton(
            buttonHeight: 60,
            backgroundColor: Colors.teal,
            onPressed: () {
              login();
            },
            buttonText: 'Login',
            textStyle: TextStyles.font20WhiteBold,
          )
        ],
      ),
    );
  }
}
