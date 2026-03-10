import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:task_manager/core/theme/app_pallete.dart';
import 'package:task_manager/features/auth/bloc/signup_bloc.dart';
import 'package:task_manager/features/auth/widgets/login_widget.dart';
import 'package:task_manager/features/task_list/pages/task_list.dart';
import 'package:task_manager/shared/extention.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  late SignupBloc signupCubit;

  @override
  void initState() {
    super.initState();
    signupCubit = SignupBloc();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => signupCubit,
        child: BlocConsumer<SignupBloc, SignupState>(
          listener: (context, state) {
            if (state is SignupSucess) {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => TaskList()),
                (route) => false,
              );
            }
          },
          builder: (context, state) {
            return SingleChildScrollView(
              child: Container(
                padding: EdgeInsets.all(16),
                height: context.screenHeight - 90,
                child: Form(
                  key: signupCubit.sigupkey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Sign up to get started',
                        style: GoogleFonts.inter(
                          color: AppPallete.primaryColor,
                          fontSize: 30,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 57),
                      // LoginWidget(
                      //   controller: TextEditingController(),
                      //   hintText: 'Username',
                      //   onchange: (value) {},
                      // ),
                      // SizedBox(height: 15),
                      LoginWidget(
                        controller: signupCubit.emailController,
                        hintText: 'Email',
                        inputFormatters: [
                          FilteringTextInputFormatter.deny(' '),
                        ],
                        onchange: (value) {
                          if (signupCubit.isvalidate) {
                            signupCubit.sigupkey.currentState!.validate();
                          }
                        },
                        validator: (value) {
                          final emailRegex = RegExp(
                            r'^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$',
                          );

                          if (value == null || value.isEmpty) {
                            signupCubit.emailErr.value = 'Please enter email';
                            return '';
                          } else if (!emailRegex.hasMatch(value)) {
                            signupCubit.emailErr.value =
                                'Please enter a valid email';

                            return '';
                          }
                          signupCubit.emailErr.value = '';
                          return null;
                        },
                      ),
                      ValueListenableBuilder(
                        valueListenable: signupCubit.emailErr,
                        builder: (context, value, child) {
                          return value.isEmpty
                              ? SizedBox.shrink()
                              : Text(
                                  value,
                                  style: GoogleFonts.inter(
                                    color: AppPallete.errorColor,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                                );
                        },
                      ),
                      SizedBox(height: 15),
                      LoginWidget(
                        controller: signupCubit.passwordController,
                        hintText: 'Password',
                        obscureText: signupCubit.ispasswordMask,
                        onchange: (value) {
                          if (signupCubit.isvalidate) {
                            signupCubit.sigupkey.currentState!.validate();
                          }
                        },
                        validator: (value) {
                          if (value!.length < 8) {
                            signupCubit.passwordErr.value =
                                'Enter 8 digit password';
                            return '';
                          } else {
                            signupCubit.passwordErr.value = '';
                            return null;
                          }
                        },
                        suffix: GestureDetector(
                          onTap: () {
                            signupCubit.ispasswordMask =
                                !signupCubit.ispasswordMask;
                            setState(() {});
                          },
                          child: Container(
                            height: 15,
                            width: 15,
                            alignment: Alignment.center,
                            child: SvgPicture.asset('assets/img/password.svg'),
                          ),
                        ),
                      ),
                      ValueListenableBuilder(
                        valueListenable: signupCubit.passwordErr,
                        builder: (context, value, child) {
                          return value.isEmpty
                              ? SizedBox.shrink()
                              : Text(
                                  value,
                                  style: GoogleFonts.inter(
                                    color: AppPallete.errorColor,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                                );
                        },
                      ),
                      SizedBox(height: 15),
                      LoginWidget(
                        controller: signupCubit.confirmpasswordController,
                        hintText: 'Confirm Password',
                        onchange: (value) {
                          if (signupCubit.isvalidate) {
                            signupCubit.sigupkey.currentState!.validate();
                          }
                        },
                        validator: (value) {
                          if (value!.isEmpty) {
                            signupCubit.conPasswordErr.value =
                                "Enter 8 digit password";
                            return '';
                          } else if (value !=
                              signupCubit.passwordController.text) {
                            signupCubit.conPasswordErr.value =
                                "confirm password did't match";
                            return '';
                          } else {
                            signupCubit.conPasswordErr.value = '';
                            return null;
                          }
                        },
                      ),
                      ValueListenableBuilder(
                        valueListenable: signupCubit.conPasswordErr,
                        builder: (context, value, child) {
                          return value.isEmpty
                              ? SizedBox.shrink()
                              : Text(
                                  value,
                                  style: GoogleFonts.inter(
                                    color: AppPallete.errorColor,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                                );
                        },
                      ),
                      SizedBox(height: 40),
                      ValueListenableBuilder(
                        valueListenable: signupCubit.isRegistering,
                        builder: (context, value, child) {
                          return CustomButton(
                            onTap: () {
                              if (!value) {
                                signupCubit.sigupkey.currentState!.validate();
                                signupCubit.isvalidate = true;
                                signupCubit.signupWithEmail();
                                setState(() {});
                              }
                            },
                            child: value
                                ? SpinKitThreeBounce(
                                    color: Color(0xffffffff),
                                    size: 25,
                                  )
                                : Text(
                                    'Register',
                                    style: TextStyle(
                                      color: Color(0xffffffff),
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                          );
                        },
                      ),
                      SizedBox(height: 25),
                      Align(
                        alignment: AlignmentGeometry.center,
                        child: RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: 'Already have an account? ',
                                style: GoogleFonts.inter(
                                  color: Color(0xff39605B),
                                  fontSize: 15,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              TextSpan(
                                text: 'Login',
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    Navigator.pop(context);
                                  },
                                style: GoogleFonts.inter(
                                  decoration: TextDecoration.underline,
                                  color: AppPallete.primaryColor,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
