import 'package:e_commerce/controllers/auth_controllers.dart';
import 'package:e_commerce/screens/signup_Screen.dart';
import 'package:e_commerce/utilis/all_colors.dart';
import 'package:e_commerce/utilis/all_styles.dart';
import 'package:e_commerce/widgets/custom_botton.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SigninScreen extends StatelessWidget {
  SigninScreen({super.key});
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  Auth_Controllers auth_controllers = Get.put(Auth_Controllers());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AllColors.whiteColors,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header Section with a nice shape or color
            Container(
              height: Get.height * 0.35,
              width: Get.width,
              decoration: BoxDecoration(
                color: AllColors.primaryColors.withValues(alpha: 0.1),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(50),
                  bottomRight: Radius.circular(50),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AllColors.whiteColors,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AllColors.primaryColors.withValues(alpha: 0.2),
                          blurRadius: 20,
                          offset: Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.shopping_bag_outlined,
                      size: 60,
                      color: AllColors.primaryColors,
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    'Welcome Back!',
                    style: AllStyles.titleTextStyles.copyWith(
                      color: AllColors.secondaryColors,
                      fontSize: 28,
                    ),
                  ),
                  Text(
                    'Sign in to continue your shopping',
                    style: AllStyles.subtitleTextStyles.copyWith(
                      color: AllColors.lightGreyColors,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24.0,
                vertical: 30,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Sign In",
                    style: AllStyles.titleTextStyles.copyWith(
                      fontSize: 22,
                      color: AllColors.primaryColors,
                    ),
                  ),
                  SizedBox(height: 25),

                  // Email Field
                  _buildTextField(
                    controller: emailController,
                    hintText: "Email",
                    icon: Icons.email_outlined,
                    keyboardType: TextInputType.emailAddress,
                  ),

                  SizedBox(height: 16),

                  // Password Field
                  _buildTextField(
                    controller: passwordController,
                    hintText: "Password",
                    icon: Icons.lock_outline,
                    isPassword: true,
                  ),

                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {},
                      child: Text(
                        "Forgot Password?",
                        style: AllStyles.subtitleTextStyles.copyWith(
                          fontSize: 14,
                          color: AllColors.primaryColors,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 20),

                  // Sign In Button
                  GetBuilder<Auth_Controllers>(
                    builder: (_) {
                      return auth_controllers.isLoading
                          ? Center(
                              child: CircularProgressIndicator(
                                color: AllColors.primaryColors,
                              ),
                            )
                          : CustomBotton(
                              title: 'Sign In',
                              ontap: () {
                                if (emailController.text.isNotEmpty &&
                                    passwordController.text.isNotEmpty) {
                                  auth_controllers.loginUser(
                                    emailController.text,
                                    passwordController.text,
                                  );
                                } else {
                                  Get.snackbar(
                                    "Error",
                                    "Please fill all fields",
                                    backgroundColor: Colors.red.withValues(
                                      alpha: 0.1,
                                    ),
                                    colorText: Colors.red,
                                  );
                                }
                              },
                            );
                    },
                  ),

                  SizedBox(height: 30),

                  // Social Login Placeholder
                  Row(
                    children: [
                      Expanded(child: Divider(color: Colors.grey[300])),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Text(
                          "OR",
                          style: TextStyle(
                            color: Colors.grey[500],
                            fontSize: 12,
                          ),
                        ),
                      ),
                      Expanded(child: Divider(color: Colors.grey[300])),
                    ],
                  ),

                  SizedBox(height: 20),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _socialIcon(Icons.g_mobiledata, Colors.red),
                      SizedBox(width: 20),
                      _socialIcon(Icons.apple, Colors.black),
                      SizedBox(width: 20),
                      _socialIcon(Icons.facebook, Colors.blue),
                    ],
                  ),

                  SizedBox(height: 30),

                  // Bottom Navigation
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Don\'t have an account? ',
                        style: AllStyles.subtitleTextStyles.copyWith(
                          color: AllColors.secondaryColors,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      InkWell(
                        onTap: () => Get.to(SignupScreen()),
                        child: Text(
                          'Sign Up',
                          style: AllStyles.titleTextStyles.copyWith(
                            color: AllColors.primaryColors,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    required IconData icon,
    bool isPassword = false,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AllColors.greyColors,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.transparent),
      ),
      child: TextField(
        controller: controller,
        obscureText: isPassword,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: AllColors.primaryColors, size: 20),
          hintText: hintText,
          hintStyle: AllStyles.subtitleTextStyles.copyWith(
            fontWeight: FontWeight.w400,
            color: AllColors.lightGreyColors,
            fontSize: 14,
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 15),
        ),
      ),
    );
  }

  Widget _socialIcon(IconData icon, Color color) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Icon(icon, color: color, size: 30),
    );
  }
}
