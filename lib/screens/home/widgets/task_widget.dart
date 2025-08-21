import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hive_todo/screens/tasks/add_task_view.dart';
import 'package:intl/intl.dart';

import '../../../models/task.dart';
import '../../../utils/app_colors.dart';

class TaskWidget extends StatefulWidget {
  const TaskWidget({super.key , required this.task});

  final Task task ;
  @override
  State<TaskWidget> createState() => _TaskWidgetState();
}

class _TaskWidgetState extends State<TaskWidget> {
  TextEditingController titleTextEditingController = TextEditingController() ;
  TextEditingController subtitleTextEditingController = TextEditingController() ;

@override
void initState(){
  titleTextEditingController.text = widget.task.title ;
  subtitleTextEditingController.text = widget.task.subTitle ;
  super.initState() ;
}

  @override
  void dispose(){
    titleTextEditingController.dispose() ;
    subtitleTextEditingController.dispose() ;
    super.dispose() ;
  }


  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, CupertinoPageRoute
          (builder: (ctx) => AddTaskView
          (task: widget.task,
            titleTaskController: titleTextEditingController,
            descriptionTaskController: subtitleTextEditingController ,)
        )
        ) ;
      },
      child: AnimatedContainer(
        margin: const EdgeInsets.symmetric(horizontal: 16
            ,vertical: 8),
        decoration: BoxDecoration(
          color:  widget.task.isCompleted ?
          MyColors.primaryColor.withOpacity(0.3) :
              Colors.white ,
          borderRadius: BorderRadius.circular(8) ,
          boxShadow: [BoxShadow(

            color: Colors.black.withOpacity(.05),
            offset: const Offset(0 , 3),
            blurRadius: 20 ,
          ) ,] ,
        ),
        duration: const Duration(milliseconds: 600),
        child: ListTile(
          leading: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: () {
                  widget.task.isCompleted = !widget.task.isCompleted ;
                  widget.task.save() ;
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 600),
                  decoration: BoxDecoration(
                    color:widget.task.isCompleted?
                    MyColors.primaryColor  :
                    Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(
                        color: Colors.grey,
                        width: .8
                    ) ,
                  ),
                  child: const Icon(
                    Icons.check ,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),

          title:  Padding(
            padding: const EdgeInsets.only(bottom: 5, top: 3),
            child: Text(
              titleTextEditingController.text ,
              style: TextStyle(
                color: widget.task.isCompleted ?
                MyColors.primaryColor
                :Colors.black ,
                fontWeight: FontWeight.w500 ,
                decoration: widget.task.isCompleted ?
                    TextDecoration.lineThrough
                    : null ,
              ),
            ),
          ),

          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
               Text(
                 subtitleTextEditingController.text ,
                style: TextStyle(
                  color: widget.task.isCompleted?
                  MyColors.primaryColor
                  :Colors.black,
                  fontWeight: FontWeight.w300 ,
                  decoration: widget.task.isCompleted
                    ? TextDecoration.lineThrough
                      : null ,
                ),
              )  ,
              Align(
                alignment: Alignment.centerRight,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      DateFormat('hh:mm a').format(
                  widget.task.createdAtTime ,
                ) ,
                      style: TextStyle(
                          fontSize: 14 ,
                          color: widget.task.isCompleted
                          ? Colors.white
                              : Colors.grey ,
                      ),
                    ) ,
                    Text(
                       DateFormat.yMMMEd().format(widget.task.createdAtDate),
                      style: TextStyle(
                          fontSize: 12 ,
                          color: widget.task.isCompleted
                    ? Colors.white
                        : Colors.grey ,
                      ),
                    ) ,
                  ],
                ),
              )
            ],
          ),

        ),
      ),
    ) ;
  }
}
