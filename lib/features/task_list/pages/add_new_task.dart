import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:task_manager/core/theme/app_pallete.dart';
import 'package:task_manager/features/task_list/bloc/addtask_bloc.dart';
import 'package:task_manager/features/task_list/bloc/tasklist_bloc.dart';
import 'package:task_manager/features/task_list/widgets/task_widgets.dart';
import 'package:task_manager/shared/extention.dart';

class AddNewTask extends StatefulWidget {
  const AddNewTask({
    super.key,
    this.isEdit = false,
    this.title,
    this.description,
    this.taskid,
  });
  final bool isEdit;
  final String? title;
  final String? description;
  final String? taskid;

  @override
  State<AddNewTask> createState() => _AddNewTaskState();
}

class _AddNewTaskState extends State<AddNewTask> {
  late AddNewTaskBloc addTaskCubit;

  @override
  void initState() {
    super.initState();
    addTaskCubit = AddNewTaskBloc();

    if (widget.isEdit) {
      addTaskCubit.taskTitle.text = widget.title ?? '';
      addTaskCubit.descriptionTitle.text = widget.description ?? '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => addTaskCubit,
      child: BlocConsumer<AddNewTaskBloc, AddNewTaskState>(
        listener: (context, state) {
          if (state is AddNewTaskSucess) {
            Navigator.of(context).pop(true);
          }
        },
        builder: (context, state) {
          return Scaffold(
            resizeToAvoidBottomInset: false,
            backgroundColor: AppPallete.primaryColor,
            body: Container(
              padding: EdgeInsets.only(
                left: 15,
                top: context.screenstatusbar + 20,
              ),
              child: Row(
                spacing: 10,
                children: [
                  InkWell(
                    onTap: () => Navigator.pop(context),
                    child: Icon(Icons.arrow_back_ios_new_rounded),
                  ),
                  Text(
                    'Add New Task',
                    style: GoogleFonts.inter(
                      color: Color(0xffffffff),
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            bottomSheet: Container(
              width: context.screenWidth,
              height: context.screenHeight * 0.85,
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 30),
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Color(0xff000000),
                    blurRadius: 6,
                    offset: Offset(0, 3),
                  ),
                ],
                color: Color(0xffffffff),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
              ),
              child: Form(
                key: addTaskCubit.addtaskKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Task Title',
                      style: GoogleFonts.inter(
                        color: AppPallete.primaryColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 4),
                    CommanTextField(
                      controller: addTaskCubit.taskTitle,
                      hintText: 'Task Title',
                      maxline: 1,
                      onchange: (value) {
                        if (addTaskCubit.isValidate) {
                          addTaskCubit.addtaskKey.currentState!.validate();
                        }
                      },
                      validator: (value) {
                        if (value!.isEmpty) {
                          addTaskCubit.titleErr.value =
                              'Task Title should not be empty';
                          return '';
                        } else {
                          addTaskCubit.titleErr.value = '';
                          return null;
                        }
                      },
                    ),
                    ValueListenableBuilder(
                      valueListenable: addTaskCubit.titleErr,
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
                    SizedBox(height: 20),

                    Text(
                      'Description',
                      style: GoogleFonts.inter(
                        color: AppPallete.primaryColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 4),
                    SizedBox(
                      height: 120,
                      child: CommanTextField(
                        controller: addTaskCubit.descriptionTitle,
                        hintText: 'Description',
                        maxline: 5,
                        onchange: (value) {
                          if (addTaskCubit.isValidate) {
                            addTaskCubit.addtaskKey.currentState!.validate();
                          }
                        },
                        validator: (value) {
                          if (value!.isEmpty) {
                            addTaskCubit.descriptionErr.value =
                                'Task Description should not be empty';
                            return '';
                          } else {
                            addTaskCubit.descriptionErr.value = '';
                            return null;
                          }
                        },
                      ),
                    ),
                    ValueListenableBuilder(
                      valueListenable: addTaskCubit.descriptionErr,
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
                      valueListenable: addTaskCubit.isAdding,
                      builder: (context, isloading, child) {
                        return CustomButton(
                          onTap: () {
                            if (isloading) return;
                            addTaskCubit.isValidate = true;
                            setState(() {});
                            if (addTaskCubit.addtaskKey.currentState!
                                .validate()) {
                              if (widget.isEdit) {
                                addTaskCubit.editTask(widget.taskid ?? '');
                              } else {
                                addTaskCubit.submitTask();
                              }
                            }
                          },
                          child: isloading
                              ? SpinKitThreeBounce(
                                  color: Color(0xffffffff),
                                  size: 25,
                                )
                              : Text(
                                  widget.isEdit
                                      ? 'Update Task'
                                      : 'Add New Task',
                                  style: GoogleFonts.inter(
                                    color: Color(0xffffffff),
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
