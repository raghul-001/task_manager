import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:task_manager/core/theme/app_pallete.dart';
import 'package:task_manager/features/auth/bloc/login_bloc.dart';
import 'package:task_manager/features/auth/pages/signup.dart';
import 'package:task_manager/features/auth/widgets/login_widget.dart';
import 'package:task_manager/features/task_list/pages/task_list.dart';
import 'package:task_manager/shared/extention.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  late LoginBloc loginCubit;

  @override
  void initState() {
    super.initState();
    loginCubit = LoginBloc();
  }

  @override
  void dispose() {
    loginCubit.emailController.dispose();
    loginCubit.passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (_) => loginCubit,
        child: BlocConsumer<LoginBloc, LoginState>(
          bloc: loginCubit,
          listener: (context, state) {
            if (state is LoginSucess) {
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
                height: context.screenHeight,
                child: Form(
                  key: loginCubit.loginkey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Welcome back! Glad to see you, Again!',
                        style: GoogleFonts.inter(
                          color: AppPallete.primaryColor,
                          fontSize: 30,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 57),
                      LoginWidget(
                        controller: loginCubit.emailController,
                        hintText: 'Enter Your Email',
                        inputFormatters: [
                          FilteringTextInputFormatter.deny(' '),
                        ],
                        onchange: (value) {
                          if (loginCubit.isvalidate) {
                            loginCubit.loginkey.currentState!.validate();
                          }
                        },
                        validator: (value) {
                          final emailRegex = RegExp(
                            r'^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$',
                          );

                          if (value == null || value.isEmpty) {
                            loginCubit.emailErr.value = 'Please enter email';
                            return '';
                          } else if (!emailRegex.hasMatch(value)) {
                            loginCubit.emailErr.value =
                                'Please enter a valid email';

                            return '';
                          }
                          loginCubit.emailErr.value = '';
                          return null;
                        },
                      ),
                      ValueListenableBuilder(
                        valueListenable: loginCubit.emailErr,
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
                        controller: loginCubit.passwordController,
                        hintText: 'Enter Your Password',
                        obscureText: loginCubit.ispasswordMask,
                        validator: (value) {
                          if (value!.length < 8) {
                            loginCubit.passwordErr.value =
                                'Enter 8 digit password';
                            return '';
                          } else {
                            loginCubit.passwordErr.value = '';
                            return null;
                          }
                        },
                        suffix: GestureDetector(
                          onTap: () {
                            loginCubit.ispasswordMask =
                                !loginCubit.ispasswordMask;
                            setState(() {});
                          },
                          child: Container(
                            height: 15,
                            width: 15,
                            alignment: Alignment.center,
                            child: SvgPicture.asset('assets/img/password.svg'),
                          ),
                        ),
                        onchange: (value) {
                          if (loginCubit.isvalidate) {
                            loginCubit.loginkey.currentState!.validate();
                          }
                        },
                      ),
                      ValueListenableBuilder(
                        valueListenable: loginCubit.passwordErr,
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
                      SizedBox(height: 80),
                      ValueListenableBuilder(
                        valueListenable: loginCubit.islogin,
                        builder: (context, isloading, child) {
                          return CustomButton(
                            onTap: () {
                              if (isloading) return;
                              loginCubit.isvalidate = true;
                              setState(() {});
                              loginCubit.loginkey.currentState!.validate();
                              loginCubit.login();
                            },
                            child: isloading
                                ? SpinKitThreeBounce(
                                    color: Color(0xffffffff),
                                    size: 25,
                                  )
                                : Text(
                                    'Login',
                                    style: TextStyle(
                                      color: Color(0xffffffff),
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                          );
                        },
                      ),
                      SizedBox(height: 80),
                      Align(
                        alignment: AlignmentGeometry.center,
                        child: RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: 'Don’t have an account? ',
                                style: GoogleFonts.inter(
                                  color: Color(0xff39605B),
                                  fontSize: 15,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              TextSpan(
                                text: 'Register Now',
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => Signup(),
                                      ),
                                    );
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
