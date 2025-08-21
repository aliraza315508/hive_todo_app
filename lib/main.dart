import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:hive_todo/data/hive_data_store.dart';
import 'package:hive_todo/screens/home/home.dart';

import 'models/task.dart';

void main() async {
  await Hive.initFlutter() ;

  Hive.registerAdapter<Task>(TaskAdapter()) ;

  var box = await Hive.openBox<Task>(HiveDataStore.boxName) ;

  box.values.forEach((task){
    if(task.createdAtTime.day != DateTime.now().day){
      task.delete();
    }
    else{

    }
  }) ;

  runApp(BaseWidget(child: const MyApp()));
}

class BaseWidget extends InheritedWidget {
   BaseWidget({
    super.key,
    required this.child,
  }) : super(child: child);

  final HiveDataStore dataStore = HiveDataStore() ;
  @override
  final Widget child ;

  static BaseWidget of(BuildContext context) {
    final base = context.dependOnInheritedWidgetOfExactType<BaseWidget>() ;
    if(base!= null){
      return base ;
  }
    else{
      throw StateError("Could not find ancestor widget of type BaseWidget") ;
    }
  }

  @override
  bool updateShouldNotify(covariant InheritedWidget oldWidget) {
    return false ;
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.white),
          bodySmall: TextStyle(color: Colors.white) ,
          displaySmall: TextStyle(fontWeight: FontWeight.bold) ,
        ),
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

