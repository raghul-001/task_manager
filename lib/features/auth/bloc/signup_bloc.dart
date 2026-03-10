import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:task_manager/core/constatnt.dart';
import 'package:task_manager/features/auth/pages/login.dart';
import 'package:task_manager/main.dart';

abstract class SignupState {}

class SignupInitial extends SignupState {}

class SignupSucess extends SignupState {}

class SignupFailure extends SignupState {}

class SignupLoading extends SignupState {}

class SignupBloc extends Cubit<SignupState> {
  SignupBloc() : super(SignupInitial());

  ValueNotifier emailErr = ValueNotifier<String>('');
  ValueNotifier passwordErr = ValueNotifier<String>('');
  ValueNotifier conPasswordErr = ValueNotifier<String>('');
  ValueNotifier isRegistering = ValueNotifier<bool>(false);
  bool ispasswordMask = true;
  bool isvalidate = false;

  final FirebaseAuth _auth = FirebaseAuth.instance;
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmpasswordController = TextEditingController();
  GlobalKey<FormState> sigupkey = GlobalKey<FormState>();

  String siguperr = '';

  void signupWithEmail() async {
    isRegistering.value = true;
    try {
      final userCredential = await _auth.createUserWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text,
      );

      User? user = userCredential.user;

      try {
        if (user != null) {
          await FirebaseFirestore.instance
              .collection('users')
              .doc(user.uid)
              .set({
                'email': user.email,
                'createdAt': FieldValue.serverTimestamp(),
              });
        }
      } catch (e) {
        debugPrint('add error $e');
      }

      if (user != null) {
        String token = await user.getIdToken() ?? '';
        String useruid = user.uid;

        userToken = token;
        await prefs.setString('userToken', token);
        uid = useruid;
        await prefs.setString('uid', useruid);
        emit(SignupSucess());
      }
      isRegistering.value = false;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'email-already-in-use') {
        siguperr = 'Email is already in use';
        Fluttertoast.showToast(msg: siguperr);
      } else if (e.code == 'weak-password') {
        siguperr = 'Password is too weak';
        Fluttertoast.showToast(msg: siguperr);
      } else {
        siguperr = e.message?.toString() ?? 'An error occurred';
        Fluttertoast.showToast(msg: siguperr);
      }
      print('ddddddd her ${e.toString()}');
      isRegistering.value = false;
    } catch (e) {
      isRegistering.value = false;
      siguperr = e.toString();
      Fluttertoast.showToast(msg: e.toString());
      print('ddddddd ${e.toString()}');
    }
  }
}
