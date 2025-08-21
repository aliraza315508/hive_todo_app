import 'package:flutter/material.dart';
import 'package:flutter_cupertino_datetime_picker/flutter_cupertino_datetime_picker.dart';
import 'package:hive_todo/extensions/space_exs.dart';
import 'package:hive_todo/main.dart';
import 'package:hive_todo/screens/tasks/widgets/rep_text_field.dart';
import 'package:hive_todo/screens/tasks/widgets/task_app_bar.dart';
import 'package:hive_todo/utils/app_strings.dart';
import 'package:hive_todo/utils/constants.dart';
import 'package:intl/intl.dart';

import '../../models/task.dart';
import '../../utils/app_colors.dart';

class AddTaskView extends StatefulWidget {
     const AddTaskView({super.key,
       required this.task,
       required this.titleTaskController,
       required this.descriptionTaskController ,});

    final TextEditingController? titleTaskController ;
    final TextEditingController? descriptionTaskController ;

    final Task? task ;

  @override
  State<AddTaskView> createState() => _AddTaskViewState();
}

class _AddTaskViewState extends State<AddTaskView> {
var title ;
var subTitle ;
DateTime? time ;
DateTime? date ;

String showTime(DateTime? time){
  if(widget.task?.createdAtTime == null){
    if(time == null){
      return DateFormat('hh:mm a').format(DateTime.now()).toString() ;
    }
    else {
      return DateFormat('hh:mm a').format(time).toString();
    }
  }
  else{
    return DateFormat('hh:mm a')
        .format(widget.task!.createdAtTime)
        .toString() ;
  }
}

String showDate(DateTime? date){
  if(widget.task?.createdAtDate == null){
    if(date == null){
      return DateFormat.yMMMEd().format(DateTime.now()).toString() ;
    }
    else{
      return DateFormat.yMMMEd().format(date).toString();
    }
  }else{
    return DateFormat.yMMMEd().format(widget.task!.createdAtDate).toString() ;
  }
}

DateTime showDateAsDateTime(DateTime? date){
  if(widget.task?.createdAtDate == null){
    if(date == null){
      return DateTime.now();
    }
    else{
      return date;
    }
  }else{
    return widget.task!.createdAtDate ;
  }
}


bool isTaskAlreadyExist(){
  if(widget.titleTaskController?.text == null &&
  widget.descriptionTaskController?.text == null){
    return true ;
  }
  else{
    return false ;
  }
}

dynamic isTaskAlreadyExistUpdateOtherWiseCreate() {
if(widget.titleTaskController?.text != null &&
widget.descriptionTaskController?.text != null){
  try {
    widget.titleTaskController?.text = title;
    widget.descriptionTaskController?.text = subTitle ;
    widget.task?.save() ;
    Navigator.pop(context);
  }catch(e){
    updateTaskWarning(context);
  }
}
else{
  if(title != null && subTitle != null){
            var task = Task.create(
                title: title,
                subTitle: subTitle ,
             createdAtDate: date ,
            createdAtTime: time
            ) ;
            BaseWidget.of(context).dataStore.addTask(task: task) ;

            Navigator.pop(context) ;
  }
  else{
       emptyWarning(context) ;
  }
}
}

dynamic deleteTask(){
  return widget.task?.delete() ;
}




  @override
  Widget build(BuildContext context) {


    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus!.unfocus(),
      child: Scaffold(
        appBar: const TaskAppBar(),
        body: SizedBox(
          width: double.infinity,
          height: double.infinity,
          child: Column(
            children: [
              titleAddTaskView(),

            buildTaskViewActivity(context),


              TaskViewButtons() ,

          ] ,
    ) ,
    ),
    ),

    );
  }

  Widget titleAddTaskView() {
    return SizedBox(
      width: double.infinity,
      height: 100,
      child: Row(
        children: [
          const SizedBox(
            width: 90,
            child: Divider(
              thickness: 2,
            ),
          ),
          RichText(
            text: TextSpan(
              text: isTaskAlreadyExist() ?
              MyString.addNewTask
              : MyString.updateCurrentTask,
              style: const TextStyle(
                fontSize: 35,
                color: Colors.black,
                fontWeight: FontWeight.w400,
              ),
              children: const [
                TextSpan(
                  text: MyString.taskStrnig,
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(
            width: 90,
            child: Divider(
              thickness: 2,
            ),
          ),
        ],
      ),
    );
  }

  buildTaskViewActivity(BuildContext context) {
    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.only(left: 30),
              child: Text(
                MyString.titleOfTitleTextField,
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                ),
              ),
            ),
            RepTextField(controller: widget.titleTaskController,
              onFieldSubmitted: (String inputTitle ) {
              title = inputTitle ;
              },
              onChanged: (String inputTitle) {
              title = inputTitle ;
              },
            ) ,
            10.h ,
            RepTextField(controller: widget.descriptionTaskController ,
              isForDescription: true,
              onFieldSubmitted: (String inputSubtitle) {
              subTitle = inputSubtitle ;
              },
              onChanged: (String inputSubtitle) {
              subTitle = inputSubtitle ;
              },) ,

            DateTimeSelectionWidget( onTap: (){
              showModalBottomSheet(context: context,
                builder: (_) => SizedBox(
                  height: 280,
                  child: DateTimePickerWidget(
                    initDateTime: showDateAsDateTime(time),
                    onChange: (_, __){},
                    dateFormat: 'HH:mm',
                    onConfirm: (dateTime, _){
                  setState(() {
                    if(widget.task?.createdAtTime == null){
                      time = dateTime ;
                    }
                    else{
                      widget.task!.createdAtTime = dateTime ;
                    }
                  });
                    },

                  ) ,
                ) ,
              ) ;
            } , title: "Time",
            time: showTime(time),
            isTime: true,
            )   ,

            DateTimeSelectionWidget( onTap: () {

              DatePicker.showDatePicker( 
                  context ,
                  maxDateTime: DateTime(2030,4,5) ,
                  minDateTime: DateTime.now() ,
                  initialDateTime: showDateAsDateTime(date),
                  onConfirm: (dateTime , _){
                    setState(() {
                      if(widget.task?.createdAtDate == null){
                        date = dateTime ;
                      }
                      else{
                        widget.task!.createdAtDate = dateTime ;
                      }
                    });
                  }
              ) ;
            } , title: MyString.dateString,
            time: showDate(date),
            isTime: false,
            )   ,






          ],
        ),
      ),
    ) ;
  }


Widget TaskViewButtons() {
  return Padding(
    padding: const EdgeInsets.only(bottom: 20) ,
    child: Container(
      margin: const EdgeInsets.only(bottom: 40),
      child: Row(
        mainAxisAlignment: isTaskAlreadyExist()
        ? MainAxisAlignment.center
        : MainAxisAlignment.spaceEvenly ,
        children: [
          isTaskAlreadyExist()
          ? Container()
          :

          MaterialButton(
            onPressed: () {
              deleteTask() ;
              Navigator.pop(context) ;
            } ,
            minWidth: 150,
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15) ,
            ),
            height: 50,
            child: const Row(
              children: [
                Icon(Icons.close ,
                  color: MyColors.primaryColor,
                ) ,
                Text(
                  MyString.deleteTask,
                  style: TextStyle(
                    color: MyColors.primaryColor,
                  ),
                ),
              ],
            ) ,

          ) ,
          MaterialButton(
            onPressed: () {
              isTaskAlreadyExistUpdateOtherWiseCreate() ;
            } ,
            minWidth: 150,
            color: MyColors.primaryColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15) ,
            ),
            height: 50,
            child:  Text(
              isTaskAlreadyExist()
              ? MyString.addTaskString
              :MyString.updateTaskString,
              style: const TextStyle(
                color:Colors.white,
              ),
            ) ,
          ) ,
        ],
      ),
    ),

  );
}

}



class DateTimeSelectionWidget extends StatelessWidget {
  const DateTimeSelectionWidget({
    super.key,
    required this.onTap,
    required this.title,
    required this.time,
    required this.isTime
  });

  final VoidCallback onTap ;
  final String title ;
  final String time ;
  final bool isTime ;


  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.fromLTRB(20, 20, 20, 0),
        height: 55,
        decoration: BoxDecoration(
          color: Colors.white ,
          border: Border.all(
            color: Colors.grey.shade300 ,
          ) ,
          borderRadius: BorderRadius.circular(15) ,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(padding: const EdgeInsets.only(left: 10) ,
            child: Text(
              title ,
              style: const TextStyle(
                fontSize: 16 ,
                color: Colors.grey
              ) ,
            ),
            ) ,
            Container(
              margin: const EdgeInsets.only(right: 10),
              width: isTime ? 80 : 150,
            height: 35,
            decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10) ,
            color: Colors.grey.shade100 ,
            ),
              child: Center(
                child: Text(
                  time,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold ,
                    fontSize: 16 ,
                    color: Colors.black
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

}

