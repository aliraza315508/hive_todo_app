import 'package:flutter/material.dart';

import '../../../utils/app_strings.dart';

class RepTextField extends StatelessWidget {


   const RepTextField({super.key ,
     required this.controller ,
    this.isForDescription = false,
     required this.onFieldSubmitted,
     required this.onChanged});

   final TextEditingController? controller ;
   final Function(String)? onFieldSubmitted ;
   final Function(String)? onChanged ;
   final bool isForDescription ;



  @override
  Widget build(BuildContext context) {
    return Container(
              width: double.infinity,
              margin: const EdgeInsets.symmetric(horizontal: 16),
              child: ListTile(
                title: TextFormField(
                  controller: controller,
                  decoration: InputDecoration(
                    prefixIcon: isForDescription ?
                    const Icon(Icons.bookmark_border ,
                      color: Colors.grey,) : null ,

                    counter: Container(),
                    hintText: isForDescription ? MyString.addNote
                    : null ,

                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.grey.shade300,
                      ),
                    ),
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.grey.shade300,
                      ),
                    ),
                  ),
                  maxLines: !isForDescription ? 6 : null,
                  cursorHeight: !isForDescription ? 40 : null,
                  cursorColor: Colors.blue,
                  style: const  TextStyle(
                    color: Colors.black,
                  ),

                  onFieldSubmitted: onFieldSubmitted,
                  onChanged: onChanged,
                ),
              ),

            ) ;
  }
}
