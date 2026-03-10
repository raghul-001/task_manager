import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_manager/core/constatnt.dart';
import 'package:task_manager/core/network/network.dart';

abstract class TaskListState {}

class TaskListInitial extends TaskListState {}

class TaskListSucess extends TaskListState {}

class TaskListFailure extends TaskListState {}

class TaskListLoading extends TaskListState {}

class TaskListBloc extends Cubit<TaskListState> {
  TaskListBloc() : super(TaskListInitial());

  List taskList = [];
  bool isLoading = false;

  Future<void> getTasklist() async {
    isLoading = true;
    await apiservice
        .get('users/${uid}/tasks')
        .then((value) {
          taskList = value['documents'] ?? [];
          isLoading = false;
          emit(TaskListSucess());
        })
        .catchError((e) {
          debugPrint('get list error $e');
        });
  }

  Future<void> markAsCompleted(String taskId, int index) async {
    final body = {
      "fields": {
        "title": taskList[index]?['fields']?['title'],
        "description": taskList[index]?['fields']?['description'],
        "completed": {"booleanValue": true},
        "createdAt": taskList[index]?['fields']?['createdAt'],
      },
    };
    await apiservice
        .patch('users/$uid/tasks/$taskId', body)
        .then((value) {
          taskList[index] = value;
          emit(TaskListSucess());
        })
        .catchError((e) {
          debugPrint('markAsCompleted error $e');
          emit(TaskListFailure());
        });
  }

  Future<void> deleteTask(String taskId, int index) async {
    await apiservice
        .delete('users/$uid/tasks/$taskId')
        .then((value) {
          taskList.removeAt(index);
          emit(TaskListSucess());
        })
        .catchError((e) {
          debugPrint('delete error $e');
          emit(TaskListFailure());
        });
  }
}
