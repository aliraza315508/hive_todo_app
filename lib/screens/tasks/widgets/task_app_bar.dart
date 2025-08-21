import 'package:flutter/material.dart';

class TaskAppBar extends StatelessWidget implements PreferredSizeWidget {
  const TaskAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
     width: double.infinity,
      height: 150,
      child: Padding(
        padding: const EdgeInsets.only(left: 20),
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(top :5.0),
              child: GestureDetector(
                onTap: (){
                  Navigator.pop(context) ;
                },
                child: const Icon(
                  Icons.arrow_back_rounded
                ),
              ),
            ) ,

          ],
        ),
      ),
    ) ;
  }

  @override
  Size get preferredSize => const Size.fromHeight(150);



}
