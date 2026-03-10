import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:task_manager/core/constatnt.dart';
import 'package:task_manager/core/theme/app_pallete.dart';
import 'package:task_manager/features/auth/pages/login.dart';
import 'package:task_manager/features/task_list/bloc/tasklist_bloc.dart';
import 'package:task_manager/features/task_list/pages/add_new_task.dart';
import 'package:task_manager/main.dart';
import 'package:task_manager/shared/extention.dart';

class TaskList extends StatefulWidget {
  const TaskList({super.key});

  @override
  State<TaskList> createState() => _TaskListState();
}

class _TaskListState extends State<TaskList> {
  late TaskListBloc taskListCubit;

  @override
  void initState() {
    super.initState();
    taskListCubit = TaskListBloc();
    taskListCubit.getTasklist();
  }

  Future<void> _refreshTasks() async {
    try {
      await taskListCubit.getTasklist();
    } catch (e) {
      print("Error refreshing tasks: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => taskListCubit,
      child: BlocConsumer<TaskListBloc, TaskListState>(
        listener: (context, state) {},
        builder: (context, state) {
          return Scaffold(
            backgroundColor: AppPallete.primaryColor,
            body: Container(
              padding: EdgeInsets.only(
                left: 60.width,
                right: 30.width,
                top: context.screenstatusbar + 20,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'My Task',
                    style: GoogleFonts.inter(
                      color: Color(0xffffffff),
                      fontSize: 90.font,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            floatingActionButton: FloatingActionButton(
              elevation: 8,
              shape: CircleBorder(),
              backgroundColor: AppPallete.primaryColor,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => AddNewTask()),
                ).then((value) {
                  if (value ?? false) {
                    taskListCubit.getTasklist();
                  }
                });
              },
              child: Icon(Icons.add),
            ),
            bottomSheet: Container(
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
              padding: EdgeInsets.only(top: 30.height),
              height: context.screenHeight * 0.85,
              child: taskListCubit.isLoading
                  ? Center(
                      child: CircularProgressIndicator(
                        color: AppPallete.primaryColor,
                      ),
                    )
                  : taskListCubit.taskList.isEmpty
                  ? SizedBox(
                      width: context.screenWidth,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            height: 150,
                            child: Image.asset('assets/img/empty.avif'),
                          ),
                          Text(
                            'No Task Found',
                            style: GoogleFonts.inter(
                              color: AppPallete.primaryColor,
                              fontSize: 24.font,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            'Add your first Task',
                            style: GoogleFonts.inter(
                              color: Colors.grey,
                              fontSize: 16.font,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    )
                  : RefreshIndicator(
                      onRefresh: _refreshTasks,
                      backgroundColor: Color(0xffffffff),
                      color: AppPallete.primaryColor,
                      child: ListView.builder(
                        itemCount: taskListCubit.taskList.length,
                        itemBuilder: (context, index) {
                          String title =
                              taskListCubit
                                  .taskList[index]?['fields']?['title']?['stringValue'] ??
                              '';
                          bool isCompleted =
                              taskListCubit
                                  .taskList[index]?['fields']?['completed']?['booleanValue'] ??
                              false;
                          String taskId = taskListCubit.taskList[index]?['name']
                              .split('/')
                              .last;
                          String description =
                              taskListCubit
                                  .taskList[index]?['fields']?['description']?['stringValue'] ??
                              '';

                          return Container(
                            margin: EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Color(0xffffffff),
                              borderRadius: BorderRadius.circular(8),
                              boxShadow: [
                                BoxShadow(
                                  color: Color(0xff000000).withOpacity(0.3),
                                  blurRadius: 4,
                                  offset: Offset(0, 1),
                                ),
                              ],
                            ),
                            child: ListTile(
                              leading: Container(
                                height: 20,
                                width: 20,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: isCompleted
                                      ? Colors.green
                                      : Color(0xffFfffff),
                                  border: Border.all(
                                    color: Colors.grey,
                                    width: 1.5,
                                  ),
                                  shape: BoxShape.circle,
                                ),
                                child: isCompleted
                                    ? Icon(
                                        Icons.check,
                                        size: 15,
                                        color: Color(0xffffffff),
                                      )
                                    : SizedBox.shrink(),
                              ),
                              title: Text(
                                title,
                                style: GoogleFonts.inter(
                                  color: Color(0xff0F2854),
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              subtitle: Text(
                                description,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.inter(
                                  color: Color(0xff94B4C1),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              trailing: PopupMenuButton(
                                color: Color(0xffffffff),
                                child: Icon(Icons.more_vert_rounded),
                                onSelected: (value) {
                                  if (value == 'Edit') {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => AddNewTask(
                                          description: description,
                                          title: title,
                                          isEdit: true,
                                          taskid: taskId,
                                        ),
                                      ),
                                    ).then((value) {
                                      if (value ?? false) {
                                        taskListCubit.getTasklist();
                                      }
                                    });
                                  }

                                  if (value == 'Completed') {
                                    taskListCubit.markAsCompleted(
                                      taskId,
                                      index,
                                    );
                                  }

                                  if (value == 'Delete') {
                                    taskListCubit.deleteTask(taskId, index);
                                  }
                                },
                                itemBuilder: (context) {
                                  return [
                                    if (!isCompleted)
                                      PopupMenuItem(
                                        value: 'Edit',
                                        child: Text(
                                          'Edit',
                                          style: GoogleFonts.inter(
                                            color: Color(0xff000000),
                                            fontSize: 14,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                      ),
                                    PopupMenuItem(
                                      value: 'Completed',
                                      child: Text(
                                        'Completed',
                                        style: GoogleFonts.inter(
                                          color: Color(0xff000000),
                                          fontSize: 14,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ),
                                    PopupMenuItem(
                                      value: 'Delete',
                                      child: Text(
                                        'Delete',
                                        style: GoogleFonts.inter(
                                          color: Color(0xff000000),
                                          fontSize: 14,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ),
                                  ];
                                },
                              ),
                            ),
                          );
                        },
                      ),
                    ),
            ),
            // body:
          );
        },
      ),
    );
  }
}
