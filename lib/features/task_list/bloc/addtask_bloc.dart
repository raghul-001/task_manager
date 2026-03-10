import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_manager/core/constatnt.dart';
import 'package:task_manager/core/network/network.dart';

abstract class AddNewTaskState {}

class AddNewTaskInitial extends AddNewTaskState {}

class AddNewTaskSucess extends AddNewTaskState {}

class AddNewTaskFailure extends AddNewTaskState {}

class AddNewTaskLoading extends AddNewTaskState {}

class AddNewTaskBloc extends Cubit<AddNewTaskState> {
  AddNewTaskBloc() : super(AddNewTaskInitial());

  TextEditingController taskTitle = TextEditingController();
  TextEditingController descriptionTitle = TextEditingController();
  GlobalKey<FormState> addtaskKey = GlobalKey<FormState>();
  ValueNotifier titleErr = ValueNotifier<String>('');
  ValueNotifier descriptionErr = ValueNotifier<String>('');
  ValueNotifier isAdding = ValueNotifier<bool>(false);

  bool isValidate = false;
  Future<void> submitTask() async {
    isAdding.value = true;
    final body = {
      "fields": {
        "title": {"stringValue": taskTitle.text},
        "description": {"stringValue": descriptionTitle.text},
        "completed": {"booleanValue": false},
        "createdAt": {
          "timestampValue": DateTime.now().toUtc().toIso8601String(),
        },
      },
    };

    apiservice
        .post('users/$uid/tasks', body)
        .then((value) {
          isAdding.value = false;
          emit(AddNewTaskSucess());
        })
        .catchError((e) {
          isAdding.value = false;
          debugPrint('error $e');
        });
  }

  Future<void> editTask(String taskId) async {
    isAdding.value = true;
    final body = {
      "fields": {
        "title": {"stringValue": taskTitle.text},
        "description": {"stringValue": descriptionTitle.text},
        "completed": {"booleanValue": false},
        "createdAt": {
          "timestampValue": DateTime.now().toUtc().toIso8601String(),
        },
      },
    };
    await apiservice
        .patch('users/$uid/tasks/$taskId', body)
        .then((value) {
          isAdding.value = false;
          emit(AddNewTaskSucess());
        })
        .catchError((e) {
          isAdding.value = false;
          debugPrint(' edit error $e');
        });
  }
}
