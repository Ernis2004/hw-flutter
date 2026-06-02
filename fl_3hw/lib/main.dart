import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => CalculatorScreenState();
}


class CalculatorScreenState extends State<CalculatorScreen> {

 

  final TextEditingController firstController =
      TextEditingController();

  final TextEditingController secondController =
      TextEditingController();


  double result = 0;


  double get firstValue =>
      double.tryParse(firstController.text) ?? 0;

  double get secondValue =>
      double.tryParse(secondController.text) ?? 0;


  void resetCalculator() {

    setState(() {

      firstController.clear();

      secondController.clear();

      result = 0;
    });
  }


  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.blueGrey.shade100,

      appBar: AppBar(
        title: Text("Калькулятор"),

        centerTitle: true,

        backgroundColor: Colors.deepPurple,
      ),

      body: Padding(

        padding: EdgeInsets.all(20),

        child: Column(

          mainAxisAlignment: MainAxisAlignment.center,

          children: [

          

            TextField(

              controller: firstController,

              keyboardType: TextInputType.number,

              decoration: InputDecoration(

                labelText: "Первое число",

                filled: true,

                fillColor: Colors.white,

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            SizedBox(height: 16),

          

            TextField(

              controller: secondController,

              keyboardType: TextInputType.number,

              decoration: InputDecoration(

                labelText: "Второе число",

                filled: true,

                fillColor: Colors.white,

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            SizedBox(height: 24),

            Wrap(

              spacing: 12,

              runSpacing: 12,

              alignment: WrapAlignment.center,

              children: [


                ElevatedButton(

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding: EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 16,
                    ),
                  ),

                  onPressed: () {

                    setState(() {

                      result = firstValue + secondValue;
                    });
                  },

                  child: Text(
                    "+",
                    style: TextStyle(fontSize: 24),
                  ),
                ),

               

                ElevatedButton(

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    padding: EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 16,
                    ),
                  ),

                  onPressed: () {

                    setState(() {

                      result = firstValue - secondValue;
                    });
                  },

                  child: Text(
                    "−",
                    style: TextStyle(fontSize: 24),
                  ),
                ),

                

                ElevatedButton(

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 16,
                    ),
                  ),

                  onPressed: () {

                    setState(() {

                      result = firstValue * secondValue;
                    });
                  },

                  child: Text(
                    "×",
                    style: TextStyle(fontSize: 24),
                  ),
                ),


                ElevatedButton(

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    padding: EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 16,
                    ),
                  ),

                  onPressed: () {

                    setState(() {

                      if (secondValue == 0) {

                        result = 0;

                      } else {

                        result = firstValue / secondValue;
                      }
                    });
                  },

                  child: Text(
                    "÷",
                    style: TextStyle(fontSize: 24),
                  ),
                ),

              

                ElevatedButton(

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey,
                    padding: EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 16,
                    ),
                  ),

                  onPressed: resetCalculator,

                  child: Text(
                    "Сброс",
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ],
            ),

            SizedBox(height: 30),


            Container(

              width: double.infinity,

              padding: EdgeInsets.all(20),

              decoration: BoxDecoration(

                color: Colors.white,

                borderRadius: BorderRadius.circular(16),

                boxShadow: [

                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                    offset: Offset(0, 3),
                  ),
                ],
              ),

              child: Column(

                children: [

                  Text(
                    "Результат",

                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.grey,
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(
                    "$result",

                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}