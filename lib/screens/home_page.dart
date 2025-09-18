import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:register_screen/providers/selected_terms.dart';
import 'package:register_screen/providers/user_info.dart';
import 'package:register_screen/screens/counter_page.dart';
import 'package:register_screen/widgets/custom_text_field.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController nameController = TextEditingController();
    final TextEditingController emailController = TextEditingController();
    final TextEditingController phoneController = TextEditingController();
    final TextEditingController passController = TextEditingController();
    final formKey = GlobalKey<FormState>();
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.blue[100],
        body: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Form(
              key: formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Sign Up',
                    style: TextStyle(
                      decoration: TextDecoration.underline,
                      decorationThickness: 2,
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 40),
                  CustomTextFormField(
                    hintText: 'Full Name',
                    controller: nameController,
                  ),
                  CustomTextFormField(
                    hintText: 'Email',
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  CustomTextFormField(
                    hintText: 'Mobile Number',
                    controller: phoneController,
                    keyboardType: TextInputType.phone,
                  ),
                  CustomTextFormField(
                    hintText: 'Password',
                    obscureText: true,
                    controller: passController,
                  ),
                  Row(
                    children: [
                      Consumer<SelectedTerms>(
                        builder: (_, terms, _) {
                          return GestureDetector(
                            onTap: () {
                              terms.changeTerms();
                            },
                            child: Container(
                              height: 20,
                              width: 20,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadiusDirectional.circular(
                                  4,
                                ),
                                color: Colors.white,
                              ),
                              child: terms.isSelected
                                  ? Icon(Icons.check, size: 18)
                                  : null,
                            ),
                          );
                        },
                      ),
                      SizedBox(width: 4),
                      Text(
                        'I Agree with the Terms & Services of App',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 20),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size(double.infinity, 60),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        backgroundColor: Colors.black,
                      ),
                      onPressed: () {
                        final isTermsAccepted = context
                            .read<SelectedTerms>()
                            .isSelected;
                        if (formKey.currentState!.validate() &&
                            isTermsAccepted) {
                          context.read<UserInfo>().setUserInfo(
                            name: nameController.text.trim(),
                            mail: emailController.text.trim(),
                            mobile: phoneController.text.trim(),
                            pass: passController.text.trim(),
                          );
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (_) => CounterPage()),
                          );
                        } else {
                          if (!context.read<SelectedTerms>().isSelected) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Please accept the Terms & Services.',
                                ),
                                backgroundColor: Colors.red,
                              ),
                            );
                          }
                        }
                      },
                      child: Text(
                        'Sign up',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
