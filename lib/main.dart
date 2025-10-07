import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          scaffoldBackgroundColor: Colors.black
        ),
        home: UI()
    );
  }
}

class UI extends StatelessWidget {
  const UI({super.key});

  Widget buttton(String text){
    Color bgColor = Colors.blueGrey;
    Color fontColor = Colors.white;

    if(text == "*" || text == "/" || text == "+" || text == "-"){
      bgColor = Colors.green;
    }else if(text == "C"){
      bgColor = Colors.red;
    }else if(text == "="){
      bgColor = Colors.blueAccent;
    }


    return Expanded(
      child: Padding(
          padding: EdgeInsets.all(3.0),
        child: Container(
          alignment: Alignment.center,
          height: 80,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100),
          color: bgColor,
        ),
        child:
          Text(
            text,
            style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.bold,
              color: fontColor,
            ),
            textAlign: TextAlign.center,
          ),
        )
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "KALKULATOR",
          style: TextStyle(
              fontSize: 50,
              color: Colors.white,
              fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.green,
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Container(
            alignment: Alignment.bottomRight,
            child:
            Text(
                "0",
              style: TextStyle(
                color: Colors.white,
                fontSize: 112,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Row(
            children: [
              buttton("7"),
              buttton("8"),
              buttton("9"),
              buttton("*"),
            ],
          ),
          Row(
            children: [
              buttton("4"),
              buttton("5"),
              buttton("6"),
              buttton("/"),
            ],
          ),
          Row(
            children: [
              buttton("1"),
              buttton("2"),
              buttton("3"),
              buttton("-"),
            ],
          ),
          Row(
            children: [
              buttton("C"),
              buttton("0"),
              buttton("="),
              buttton("+"),
            ],
          ),
        ],
      ),
    );
  }
}


