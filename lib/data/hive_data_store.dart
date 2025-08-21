
import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';

import '../models/task.dart';

class HiveDataStore{
  static const boxName = 'taskBox' ;

  final Box<Task> box = Hive.box<Task>(boxName) ;

  //Add new task to Box
  Future<void> addTask({required Task task}) async{
    await box.put(task.id, task) ;
  }

  //show Task
  Future<Task?> getTask({required String id}) async{
    return box.get(id) ;
  }

  //update task
  Future<void> updateTask({required Task task}) async{
    await task.save() ;
  }

  //Delete Task
  Future<void> deleteTask({required Task task}) async{
    await task.delete() ;
  }

  //Listen to BoxChanges
  //Using this method we will listen to box changes and update
  // the ui accordingly

  ValueListenable<Box<Task>> listenToTask() => box.listenable() ;

}