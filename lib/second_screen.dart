import 'package:bmi_calculator/homescreen.dart';
import 'package:flutter/material.dart';
import 'package:bmi_calculator/constant.dart';

class ResultScreen extends StatefulWidget {
  const ResultScreen({super.key, required this.bmiResult});
  final int bmiResult;

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  var bmiColor = Colors.white;
  var bmiText = 'Normal';
  var imagepath = 'normal';

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    updateUI();
  }

  void updateUI() {
    var bmi = widget.bmiResult;
    if (bmi < 18) {
      setState(() {
        bmiColor = Colors.lightBlue;
        bmiText = 'UnderWeight';
        imagepath = 'underweight';
      });
    } else if (bmi >= 18 && bmi <= 25) {
      setState(() {
        bmiColor = Colors.lightBlue;
        bmiText = 'Normal';
        imagepath = 'normal';
      });
    } else if (bmi >= 26 && bmi <= 30) {
      setState(() {
        bmiColor = Colors.yellowAccent;
        bmiText = 'OverWeight';
        imagepath = 'overweight';
      });
    } else if (bmi >= 31 && bmi <= 35) {
      setState(() {
        bmiColor = Colors.orange;
        bmiText = 'Obese';
        imagepath = 'obese';
      });
    } else if (bmi >= 36) {
      setState(() {
        bmiColor = Colors.red;
        bmiText = 'Extreme Obese';
        imagepath = 'extreme';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: darkBlueColour,
        centerTitle: true,
        title: Text("Result Screen", style: textStyle),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 24),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      backgroundColor: darkBlueColour,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: width,
              height: 180,
              decoration: BoxDecoration(
                color: blueColor,
                borderRadius: BorderRadius.all(Radius.circular(5)),
              ),
              child: Column(
                children: [
                  Text("Your BMI value is", style: textStyle),
                  Text(widget.bmiResult.toString(), style: numberTextStyle),
                  Text(
                    '$bmiText',
                    style: textStyle.copyWith(
                      color: bmiColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            Image.asset('images/$imagepath.png', height: height * 0.55),
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Container(
                margin: EdgeInsets.all(10),
                height: 50,
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  color: Colors.pink,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    "Calculate Again",
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
