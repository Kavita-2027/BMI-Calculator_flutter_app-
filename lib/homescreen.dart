import 'package:bmi_calculator/second_screen.dart';
import 'package:flutter/material.dart';
import 'package:bmi_calculator/constant.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class Homescreen extends StatefulWidget {
  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  int heightSlider = 120;
  int age = 20;
  int weight = 50;
  Color maleColour = Color(0xff033e66);
  Color femaleColour = Color(0xff033e66);

  void selectGender(bool gender) {
    if (gender) {
      setState(() {
        maleColour = blueColor;
        femaleColour = selectedColor;
      });
    } else {
      setState(() {
        maleColour = selectedColor;
        femaleColour = blueColor;
      });
    }
  }

  addSubAge(bool Ageadd) {
    if (Ageadd) {
      setState(() {
        age++;
      });
    } else {
      age--;
    }
  }

  addSubWeight(bool Weightadd) {
    if (Weightadd) {
      setState(() {
        weight++;
      });
    } else {
      weight--;
    }
  }

  void calculateBMI() {
    var heightInMeter = heightSlider / 100;
    var bmi = weight / (heightInMeter * heightInMeter);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultScreen(bmiResult: bmi.round()),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: darkBlueColour,
        title: Text("BMI Calculator", style: textStyle),
      ),
      backgroundColor: darkBlueColour,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    selectGender(true);
                  });
                },
                child: Row(
                  children: [
                    Expanded(
                      child: ReusableCard(
                        Colour: maleColour,
                        cardChild: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: FaIcon(
                                FontAwesomeIcons.mars,
                                color: Colors.white,
                                size: 80,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: Text("Male", style: textStyle),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            selectGender(false);
                          });
                        },
                        child: ReusableCard(
                          Colour: femaleColour,
                          cardChild: Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(10.0),
                                child: FaIcon(
                                  FontAwesomeIcons.venus,
                                  color: Colors.white,
                                  size: 80,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(10.0),
                                child: Text("Female", style: textStyle),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: ReusableCard(
                      Colour: blueColor,
                      cardChild: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text("Height", style: textStyle),
                          ),
                          Text("$heightSlider cm", style: numberTextStyle),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Slider(
                              min: 120,
                              max: 200,
                              activeColor: Colors.white,
                              inactiveColor: Colors.white70,
                              thumbColor: Colors.pink,
                              value: heightSlider.toDouble(),
                              onChanged: (double value) {
                                setState(() {
                                  heightSlider = value.toInt();
                                });
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: ReusableCard(
                      Colour: blueColor,
                      cardChild: Column(
                        children: [
                          Text("AGE", style: textStyle),
                          Text("$age", style: numberTextStyle),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: RoundButton(
                                  icon: FontAwesomeIcons.plus,
                                  onPressed: () {
                                    setState(() {
                                      addSubAge(true);
                                    });
                                  },
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: RoundButton(
                                  icon: FontAwesomeIcons.minus,
                                  onPressed: () {
                                    setState(() {
                                      addSubAge(false);
                                    });
                                  },
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: ReusableCard(
                      Colour: blueColor,
                      cardChild: Column(
                        children: [
                          Text("WEIGHT", style: textStyle),
                          Text("$weight", style: numberTextStyle),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: RoundButton(
                                  icon: FontAwesomeIcons.plus,
                                  onPressed: () {
                                    setState(() {
                                      addSubWeight(true);
                                    });
                                  },
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: RoundButton(
                                  icon: FontAwesomeIcons.minus,
                                  onPressed: () {
                                    setState(() {
                                      addSubWeight(false);
                                    });
                                  },
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            GestureDetector(
              onTap: () {
                calculateBMI();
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
                    "Calculate BMI",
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

class ReusableCard extends StatelessWidget {
  ReusableCard({required this.Colour, required this.cardChild});
  Color Colour;
  final Widget cardChild;

  @override
  Widget build(BuildContext context) {
    return Container(
      child: cardChild,
      margin: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colour,
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}

class RoundButton extends StatelessWidget {
  const RoundButton({super.key, required this.icon, required this.onPressed});

  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return RawMaterialButton(
      onPressed: onPressed,
      elevation: 6.0,
      constraints: BoxConstraints(minHeight: 56.0, minWidth: 56.0),
      shape: CircleBorder(),
      fillColor: Colors.blueGrey,
      child: Icon(icon),
    );
  }
}
