import 'package:flutter/material.dart' ;
import 'package:ftoast/ftoast.dart' ;
import 'package:hive_todo/main.dart';
import 'package:hive_todo/utils/app_strings.dart';
import 'package:panara_dialogs/panara_dialogs.dart';


String lottieURL = 'assets/lottie/1.json' ;

dynamic emptyWarning(BuildContext context){
  return FToast.toast(context ,
  msg: MyString.oopsMsg ,
    subMsg: 'You must Fill all the fields!' ,
    corner: 20.0 ,
    duration: 2000 ,
    padding: const EdgeInsets.all(20),
  ) ;
}

dynamic updateTaskWarning(BuildContext context){
  return FToast.toast(context ,
    msg: MyString.oopsMsg ,
    subMsg: 'You must edit the tasks then try to update it!' ,
    corner: 20.0 ,
    duration: 5000 ,
    padding: const EdgeInsets.all(20),
  ) ;
}

dynamic noTaskWarning(BuildContext context){
  return PanaraInfoDialog.showAnimatedGrow
    (context,
      title: MyString.oopsMsg,
      message: "There is no Task For Delete!\n Try adding some and then try to delete it!",
      buttonText: "Okay",
      onTapDismiss: (){
      Navigator.pop(context) ;
      },
      panaraDialogType: PanaraDialogType.warning
  ) ;
}

dynamic deleteAllTask(BuildContext context){
  return PanaraConfirmDialog.show(context,
      title: MyString.areYouSure,
      message: "Do you really want to delete all Tasks\n you will not be able to undo this action",
      confirmButtonText: "Yes",
      cancelButtonText: "No",
      onTapConfirm: (){
    BaseWidget.of(context).dataStore.box.clear();
    Navigator.pop(context) ;
      },
      onTapCancel: (){
    Navigator.pop(context) ;
      },
      panaraDialogType: PanaraDialogType.error , barrierDismissible: false) ;
}