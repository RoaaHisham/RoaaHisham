import 'package:flutter/material.dart';

class GanderContainer extends StatelessWidget {
  const GanderContainer({super.key , required this.txt , required this.onTap , required this.isMale});
final String txt;
final Function() onTap;
final bool isMale;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap ,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: (isMale == true && txt == "Male" ) || (isMale == false && txt == "Female" )? Colors.pink : Color(0xFF000439),

          ),
          margin: EdgeInsets.all(10),
          padding: EdgeInsets.all(10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                txt == "Male"? Icons.male:Icons.female,
                color: Colors.white,
                size: 80,
              ),
              Text(txt , style: TextStyle(color: Colors.white, fontSize: 24 , fontWeight: FontWeight.bold),)
            ],
          ),
        ),
      ),
    );
  }
}
