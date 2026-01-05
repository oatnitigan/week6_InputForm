import 'package:flutter/material.dart';
import 'shopping.dart';

class Inputform extends StatefulWidget {
  const Inputform({super.key});

  @override
  State<Inputform> createState() => _InputformState();
}

class _InputformState extends State<Inputform> {
  var _productName, _cusName;

  final _proCon = TextEditingController();
  final _cusCon = TextEditingController();

  void initState() {
    super.initState();
    _proCon.addListener(_updateText);
    _cusCon.addListener(_updateText);
  }

  void _updateText() {
    setState(() {
      _productName = _proCon.text;
      _cusName = _cusCon.text;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("APP BAR")),
      body: Container(
        padding: EdgeInsets.all(20.0),
        child: ListView(
          children: [
            Text("INPUT FORM", style: TextStyle(fontSize: 30)),
            SizedBox(height: 20),
            TextField(
              controller: _proCon,
              decoration: InputDecoration(
                hintText: 'Product Name',
                icon: Icon(Icons.verified),
              ),
            ),
            SizedBox(height: 20),
            TextFormField(
              controller: _cusCon,
              decoration: InputDecoration(
                labelText: 'Customer Name',
                icon: Icon(Icons.sentiment_very_satisfied_outlined),
              ),
            ),
            SizedBox(height: 20),
            btn(),
            SizedBox(height: 20),
            Text("Product Name is : ${_proCon.text}"),
            SizedBox(height: 20),
            Text("Customer Name is : ${_cusCon.text}"),
          ],
        ),
      ),
    );
  }

  OutlinedButton btn() {
    return OutlinedButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) {
              return formShopping(productName: _proCon.text);
            },
          ),
        );
      },
      child: Text("SUBMIT"),
      style: OutlinedButton.styleFrom(fixedSize: Size(150, 60)),
    );
  }
}
