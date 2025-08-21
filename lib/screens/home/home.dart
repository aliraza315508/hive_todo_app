import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slider_drawer/flutter_slider_drawer.dart';
import 'package:hive/hive.dart';
import 'package:hive_todo/extensions/space_exs.dart';
import 'package:hive_todo/main.dart';
import 'package:hive_todo/models/task.dart';
import 'package:hive_todo/screens/home/components/fab.dart';
import 'package:hive_todo/screens/home/widgets/drawer.dart';
import 'package:hive_todo/screens/home/widgets/home_app_bar.dart';
import 'package:hive_todo/screens/home/widgets/task_widget.dart';
import 'package:hive_todo/utils/app_colors.dart';
import 'package:hive_todo/utils/app_strings.dart';
import 'package:hive_todo/utils/constants.dart';
import 'package:lottie/lottie.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  GlobalKey<SliderDrawerState> drawerKey = GlobalKey<SliderDrawerState>();

  int checkDoneTask(List<Task> task) {
    int i = 0;
    for (Task doneTasks in task) {
      if (doneTasks.isCompleted) {
        i++;
      }
    }
    return i;
  }

  dynamic valueOfTheIndicator(List<Task> task) {
    if (task.isNotEmpty) {
      return task.length;
    } else {
      return 3;
    }
  }


  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme
        .of(context)
        .textTheme;

    final base = BaseWidget.of(context);

    return ValueListenableBuilder(
        valueListenable: base.dataStore.listenToTask(),
        builder: (ctx, Box<Task> box, Widget? child) {
          var tasks = box.values.toList();
          tasks.sort((a, b) => a.createdAtDate.compareTo(b.createdAtDate));
          return Scaffold(
            backgroundColor: Colors.white,

            floatingActionButton: const Fab(),


            body: SliderDrawer(
              key: drawerKey,
              isDraggable: false,
              animationDuration: 1000,

              slider: const CustomDrawer(),

              appBar: HomeAppBar(
                drawerKey: drawerKey,
              ),

              child: HomeBody(textTheme, base, tasks),
            ),
          );
        }
    );
  }

  Widget HomeBody(TextTheme textTheme,
      BaseWidget base,
      List<Task> tasks) {
    return SizedBox(
      width: double.infinity,
      height: double.infinity,
      child: Column(
        children: [

          Container(
            margin: const EdgeInsets.only(top: 25),
            width: double.infinity,
            height: 100,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 30,
                  height: 30,
                  child: CircularProgressIndicator(
                    value: checkDoneTask(tasks) / valueOfTheIndicator(tasks),
                    backgroundColor: Colors.grey,
                    valueColor: const AlwaysStoppedAnimation(
                      MyColors.primaryColor,
                    ),
                  ),
                ),

                25.w
                ,
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      MyString.mainTitle,
                      style: textTheme.displaySmall,
                    ),
                    3.h,
                    Text(
                      "${checkDoneTask(tasks)} of ${tasks.length} tasks",
                      style: textTheme.titleMedium,
                    ),
                  ],
                )
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(top: 10),
            child: Divider(
              thickness: 2,
              indent: 100,
            ),
          ),

          Expanded(
            child: SizedBox(
              width: double.infinity,
              height: 745,
              child: tasks.isNotEmpty ? ListView.builder(
                itemCount: tasks.length,
                scrollDirection: Axis.vertical,
                itemBuilder: (context, index) {
                  var task = tasks[index];
                  return Dismissible(
                    direction: DismissDirection.horizontal,
                    background: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.delete_outline,
                          color: Colors.grey,
                        ),
                        8.w,
                        const Text(
                          "This task will be deleted",
                          style: TextStyle(
                              color: Colors.grey
                          ),
                        )

                      ],
                    ),
                    onDismissed: (_) {
                      base.dataStore.deleteTask(task: task);
                    },
                    key: Key(task.id),
                    child: TaskWidget(task: task),
                  );
                },
              ) : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FadeIn(
                    child: SizedBox(
                      width: 200,
                      height: 200,
                      child:
                      Lottie.asset(lottieURL,
                        animate: tasks.isNotEmpty ? false : true,
                      ),
                    ),
                  ),
                  FadeInUp(child: const Text(
                    MyString.doneAllTask,
                  ),
                  ),
                ],
              ),
            ),
          ),


        ],
      ),
    );
  }

}


