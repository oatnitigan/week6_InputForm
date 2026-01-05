import 'package:flutter/material.dart';
import 'dart:math';
import 'shopping.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    //Random random = Random();
    //int randomNumber = random.nextInt(10); // Generates a number between 0 and 9

    return Scaffold(
      appBar: AppBar(title: Text("APP BAR")),
      //body: Text(randomNumber.toString(), style: TextStyle(fontSize: 40)),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(8.0),
            child: Center(
              child: Column(
                children: [
                  newBTN(context),
                  SizedBox(height: 30),
                  newBTN(context),
                  SizedBox(height: 30),
                  newBTN(context),
                  SizedBox(height: 30),
                  OutlinedButton(
                    onPressed: () {},
                    child: Text("OUTLINED BUTTON"),
                    style: OutlinedButton.styleFrom(fixedSize: Size(200, 100)),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text("T E X T   B U T T O N"),
                    style: TextButton.styleFrom(fixedSize: Size(200, 100)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  ElevatedButton newBTN(BuildContext context) {
    return ElevatedButton(
      //ElevatedButton.icon(
      //label: Text("Go to Shopping"),
      //icon: Icon(Icons.add_shopping_cart_outlined, size: 50),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Go to Shopping", style: TextStyle(fontSize: 20)),
          Icon(Icons.add_shopping_cart_outlined, size: 30),
        ],
      ),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) {
              return formShoping();
            },
          ),
        );
      },
      /*
                  onPressed: () => showDialog(
                    context: context,
                    builder: (BuildContext context) => AlertDialog(
                      title: Text("Alert Dialog Title"),
                      content: Text("Alert Dialog Description"),
                      actions: <Widget>[
                        TextButton(
                          onPressed: () => Navigator.pop(context, 'Cancel'),
                          child: Text("Cancel"),
                        ),
                        TextButton(
                          onPressed: () => Navigator.pop(context, 'OK'),
                          child: Text("OK"),
                        ),
                      ],
                    ),
                  ),*/
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.all(20.0),
        textStyle: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
        backgroundColor: Colors.amber,
        foregroundColor: Colors.black,
        elevation: 15,
        shadowColor: Colors.red,
        side: BorderSide(color: Colors.blue, width: 2),
        shape: StadiumBorder(),
        fixedSize: Size(250, 100),
      ),
    );
  }
}
