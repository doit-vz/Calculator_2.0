import 'package:flutter/material.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});
  static const List<List<String>> buttonList = [
    ['x2', 'C', '<-', '/'],
    ['7', '8', '9', '*'],
    ['4', '5', '6', '_'],
    ['1', '2', '3', '+'],
    ['+/-', '0', '.', '='],
  ];

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final TextEditingController tfController = TextEditingController(text: '0');
  int firstValue = 0;
  int secondValue = 0;
  String sign = '';
  void buttonPressed(String value) {
    setState(() {
      // print('$firstValue : $sign : $secondValue');
      if (firstValue == 0 && '123456789'.contains(value) && sign.isEmpty) {
        firstValue = int.parse(value);
      } else if (firstValue != 0 &&
          '1234567890'.contains(value) &&
          sign.isEmpty) {
        firstValue = int.parse('$firstValue$value');
      } else if (firstValue == 0 && '+-/*='.contains(value) && sign.isEmpty) {
        firstValue = 0;
      } else if (firstValue != 0 && '+-/*'.contains(value) && sign.isEmpty) {
        sign = value;
      } else if (firstValue != 0 &&
          '1234567890'.contains(value) &&
          sign.isNotEmpty &&
          secondValue == 0) {
        secondValue = int.parse(value);
      } else if (firstValue != 0 &&
          '1234567890'.contains(value) &&
          sign.isNotEmpty &&
          secondValue != 0) {
        secondValue = int.parse('$secondValue$value');
      } else if (firstValue != 0 &&
          secondValue != 0 &&
          '+-/*='.contains(value) &&
          sign.isNotEmpty) {
        firstValue = switch (sign) {
          '+' => firstValue + secondValue,
          '-' => firstValue + secondValue,
          '*' => firstValue + secondValue,
          '/' => firstValue + secondValue,
          _ => 0,
        };
        if ('+-/*'.contains(value)) {
          sign = value;
        }
        secondValue = 0;
        // firstValue = int.parse('$secondValue$value');
      }
      print('$firstValue : ${sign.isEmpty} : $sign : $secondValue');
      tfController.text = '$firstValue';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(width: 50),
              Text(
                'Calculator',
                maxLines: 1,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Icon(Icons.keyboard_double_arrow_left_rounded),
              ),
            ],
          ),
          SizedBox(height: 20),
          TextField(
            controller: tfController,
            readOnly: true,
            keyboardType: TextInputType.none,
            textAlign: TextAlign.end,
            style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 5),
            ),
          ),
          for (var rows in CalculatorPage.buttonList)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                for (var i in rows)
                  CalcButtons(
                    buttonValue: i,
                    onPressed: () => buttonPressed(i),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}

class CalcButtons extends StatelessWidget {
  final String buttonValue;
  final VoidCallback onPressed;

  const CalcButtons({
    super.key,
    required this.buttonValue,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ButtonStyle(
        // backgroundColor: WidgetStatePropertyAll(Colors.white10),
        padding: WidgetStatePropertyAll(EdgeInsets.all(20)),
      ),
      onPressed: onPressed,
      child: Text(
        buttonValue,
        style: TextStyle(fontSize: 20),
        selectionColor: Colors.white10,
      ),
    );
  }
}
