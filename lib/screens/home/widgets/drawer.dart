import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hive_todo/extensions/space_exs.dart';
import 'package:hive_todo/utils/app_colors.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    List<IconData> iconsList = [
      CupertinoIcons.home ,
      CupertinoIcons.person_fill ,
      CupertinoIcons.settings ,
      CupertinoIcons.info_circle_fill ,
    ] ;

    List<String> titlesList = [
      "Home" ,
      "Profile",
      "Settings" ,
      "Details"
    ] ;
    var textTheme = Theme.of(context).textTheme ;
    return SingleChildScrollView(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 90),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: MyColors.primaryGradientColor ,
            begin: Alignment.topLeft ,
              end: Alignment.bottomRight ,
          ) ,
        ),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage( "assets/images/A.jpg"),
            ) ,
            8.h ,
            Text("Ali Raza" , style: textTheme.bodyMedium, ) ,
            Text("Flutter Developer" , style: textTheme.bodySmall,) ,
            InkWell(
              onTap: () {},
              child: Container(
                margin: const EdgeInsets.symmetric(
                  vertical: 30 ,
                  horizontal: 10 ,
                ),
                width: double.infinity,
                height: 300,
                child: ListView.builder(
                    itemCount: iconsList.length,
                    itemBuilder: (BuildContext context , int index){
                      return ListTile(
                        leading: Icon(iconsList[index] , size: 30,color: Colors.white,),
                        title: Text(titlesList[index] , style: const TextStyle(
                          color: Colors.white ,
                        ),),
                      ) ;
                    },
              ) ,
              ),
            ) ,
          ],
        ),
      ),
    ) ;

  }
}
