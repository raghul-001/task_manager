import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:task_manager/core/constatnt.dart';
import 'package:task_manager/features/auth/pages/login.dart';
import 'package:task_manager/main.dart';

abstract class LoginState {}

class LoginInitial extends LoginState {}

class LoginSucess extends LoginState {}

class LoginFailure extends LoginState {}

class LoginLoading extends LoginState {}

class LoginBloc extends Cubit<LoginState> {
  LoginBloc() : super(LoginInitial());

  ValueNotifier emailErr = ValueNotifier<String>('');
  ValueNotifier passwordErr = ValueNotifier<String>('');
  ValueNotifier islogin = ValueNotifier<bool>(false);

  bool ispasswordMask = true;
  bool isvalidate = false;

  final FirebaseAuth _auth = FirebaseAuth.instance;
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  GlobalKey<FormState> loginkey = GlobalKey<FormState>();

  Future<void> login() async {
    islogin.value = true;
    try {
      UserCredential result = await FirebaseAuth.instance
          .signInWithEmailAndPassword(
            email: emailController.text,
            password: passwordController.text,
          );

      User? user = result.user;
      if (user != null) {
        String token = await user.getIdToken() ?? '';

        print('cccccccc $token');
        print('cccccccc $uid');

        String useruid = user.uid;
        userToken = token;
        await prefs.setString('userToken', token);
        uid = useruid;
        await prefs.setString('uid', useruid);
      }
      islogin.value = false;
      emit(LoginSucess());
    } on FirebaseAuthException catch (e) {
      islogin.value = false;

      // Check for specific error code
      if (e.code == 'invalid-credential') {
        Fluttertoast.showToast(msg: 'Invalid credentials, please try again');
      } else if (e.code == 'user-not-found') {
        Fluttertoast.showToast(msg: 'User not found');
      } else if (e.code == 'wrong-password') {
        Fluttertoast.showToast(msg: 'Incorrect password');
      } else {
        Fluttertoast.showToast(msg: e.message ?? 'An error occurred');
      }

      debugPrint('firebase error: $e');
    } catch (e) {
      islogin.value = false;
      debugPrint('firebase error: $e');
    }
  }
}
