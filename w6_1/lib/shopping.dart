import 'package:flutter/material.dart';
//import 'inputForm.dart';

class formShopping extends StatelessWidget {
  //const formShoping({super.key});
  const formShopping({super.key, required this.productName});
  final String productName;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("SHOPPING")),
      body: Container(
        child: ListView(
          children: [
            ListTile(leading: Icon(Icons.wallet), title: Text(productName)),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(fixedSize: Size(200, 80)),
              child: Text("GO BACK"),
            ),
          ],
        ),
      ),
    );
  }
}
