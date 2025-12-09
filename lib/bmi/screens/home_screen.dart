
import 'dart:math';

import 'package:flutter/material.dart';

import '../widgets/gander_container.dart';
import 'result_screen.dart';
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isMale = true;
  double height = 170;
  int age = 18 , weight = 70;
  int minAge = 1;
  int maxAge = 120;
  int minWeight = 5;
  int maxWeight = 200;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF000439),
      appBar: AppBar(
        backgroundColor: Color(0xFF000439),
        title: Text('BMI Calculator' , style: TextStyle(color: Colors.pink),),
        centerTitle: true,

      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [

          Expanded(
            child: Row(
              children: [
                GanderContainer(
                    txt:"Male",
                    onTap: (){
                      isMale = true;
                      setState(() {});
                    },
                  isMale: isMale,
                ),
                GanderContainer(
                    txt:"Female",
                    onTap: (){
                      isMale = false;
                      setState(() {});

                    },
                  isMale: isMale,
          ),
              ],

            ),
          ),
          Expanded(

            child: Container(
              margin: EdgeInsets.all(10),
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color:  Colors.pink,
              ),
              child:
              Column(
                children: [
                  Text("HEIGHT" ,style: TextStyle(fontWeight: FontWeight.bold , fontSize: 24),),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline:TextBaseline.alphabetic,
                    children: [
                      Text(height.round().toString() ,style: TextStyle(color: Color(0xFF000439), fontWeight: FontWeight.bold , fontSize: 50),),
                      Text("cm" ,style: TextStyle(color: Color(0xFF000439),fontWeight: FontWeight.bold ,fontSize: 16),)
                    ],
                  ),
                  Slider(
                    thumbColor: Color(0xFF000439),
                      activeColor: Color(0xFF000439),
                      min: 50,
                      max: 220,
                      value: height, onChanged: (value){
                      height = value;
                      setState(() {});
                  }
                  )
                ],
              ),
            ),
          ),
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    margin: EdgeInsets.all(10),
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: Colors.pink,


                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Weight" ,style: TextStyle(fontSize: 24 , color: Color(0xFF000439)),),
                        Text(weight.toString() , style: TextStyle(fontSize: 24 , color:Colors.white ),),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            ElevatedButton(onPressed: (){
                              if (weight > minWeight) {
                                weight--;
                                setState(() {});
                              }
                              ElevatedButton.styleFrom(
                                backgroundColor: Color(0xFF000439),
                                foregroundColor: Colors.pink
                              );
                            }, child: Icon(Icons.remove)),
                            ElevatedButton(onPressed: (){
                              if (weight < maxWeight) {
                                weight++;
                                setState(() {});
                              }
                            }, child: Icon(Icons.add)),

                          ],
                        )

                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    margin: EdgeInsets.all(10),
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: Colors.pink,


                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Age" ,style: TextStyle(fontSize: 24 , color: Color(0xFF000439)),),
                        Text(age.toString() , style: TextStyle(fontSize: 24 , color:Colors.white ),),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            ElevatedButton(onPressed: (){
                              if (age > minAge) {
                                age--;
                                setState(() {});
                              }
                              ElevatedButton.styleFrom(
                                  backgroundColor: Color(0xFF000439),
                                  foregroundColor: Colors.pink
                              );
                            }, child: Icon(Icons.remove)),
                            ElevatedButton(onPressed: (){
                              if (age < maxAge) {
                                age++;
                                setState(() {});
                              }
                            }, child: Icon(Icons.add)),

                          ],
                        )

                      ],
                    ),
                  ),
                ),

              ],
            ),
          ),
          ElevatedButton(
              onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context) => ResultScreen(
                  result: weight / pow(height / 100, 2),
                ),));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pink,
                foregroundColor:Color(0xFF000439),
                padding: EdgeInsets.all(16),
              ),
              child: Text("Calculate"))

        ],
      ),
    );
  }
}