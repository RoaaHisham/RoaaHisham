import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key, required this.result});

  final double result ;
  String get healthiness{
    String healthinessString;
    if(result < 18.5)
    {
      healthinessString = "Underweight";
    }
    else if(result <= 24.9)
    {
      healthinessString = "Normal";
    }
    else if(result <= 29.9)
    {
      healthinessString = "Overweight";
    }
    else if(result <= 34.9)
    {
      healthinessString = "Obese";
    }
    else
    {
      healthinessString = "Extremely Obese";
    }
    return healthinessString;
  }

  double get roundedResult{
    return (result * 10).round() / 10;
  }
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
            Text("Your Result" , style: TextStyle(color: Colors.pink, fontSize: 50),),
            Expanded(
              child: Container(
                margin: EdgeInsets.all(10),
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.pink,
                ),
                child:
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(healthiness ,style: TextStyle(color: Color(0xFF000439),fontSize: 24 , fontWeight: FontWeight.bold) ,),
                    Text(roundedResult.toString(),style: TextStyle(fontSize: 80 ,fontWeight: FontWeight.bold ,color: Color(0xFF000439)),)
                    ,Text("Your Weight is $healthiness" , style: TextStyle(fontWeight: FontWeight.bold , fontSize: 30 ,color: Color(0xFF000439)),)
                  ],
                ),
              ),
            ),
            SizedBox(
              height: 20,
            ),
            ElevatedButton(
                onPressed: (){
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink,
                  foregroundColor:Color(0xFF000439),
                  padding: EdgeInsets.all(16),
                ),
                child: Text("Re-Calculate"))
          ],
        ),
    );
  }
}

