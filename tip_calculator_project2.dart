import 'package:flutter/material.dart';

void main() {
  runApp(TipCalculatorApp());
}

class TipCalculatorApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tip Calculator',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Color(0xFF3268D5)),
      home: TipPage(),
    );
  }
}

class TipPage extends StatefulWidget {
  @override
  State<TipPage> createState() => _TipPageState();
}

class _TipPageState extends State<TipPage> {
  double bill = 1000;
  double tipPercent = 10;
  int people = 4;

  double get tip => bill * tipPercent / 100;
  double get total => bill + tip;
  double get tipPerPerson => tip / people;
  double get totalPerPerson => total / people;

  String money(double amount) => '₹${amount.toStringAsFixed(2)}';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF3F6FB),
      appBar: AppBar(
        title: Text('Tip Calculator',
            style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Color(0xFF142B4A),
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(18),
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 440),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('Split the bill, simply.',
                      style: TextStyle(fontSize: 25,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF142B4A))),
                  SizedBox(height: 6),
                  Text('Enter your bill and choose a tip.',
                      style: TextStyle(color: Color(0xFF718096))),
                  SizedBox(height: 20),
                  Card(
                    color: Colors.white,
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('BILL AMOUNT',
                              style: TextStyle(fontWeight: FontWeight.bold,
                                  color: Color(0xFF718096), fontSize: 11)),
                          SizedBox(height: 10),
                          TextField(
                            keyboardType: TextInputType.numberWithOptions(decimal: true),
                            decoration: InputDecoration(
                              prefixText: '₹ ',
                              hintText: 'Enter bill amount',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12)),
                            ),
                            onChanged: (value) {
                              setState(() {
                                bill = double.tryParse(value) ?? 0;
                                if (bill < 0) bill = 0;
                              });
                            },
                          ),
                          SizedBox(height: 22),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('TIP PERCENTAGE',
                                  style: TextStyle(fontWeight: FontWeight.bold,
                                      color: Color(0xFF718096), fontSize: 11)),
                              Text('${tipPercent.round()}%',
                                  style: TextStyle(fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF3268D5))),
                            ],
                          ),
                          Slider(
                            value: tipPercent,
                            min: 0,
                            max: 30,
                            divisions: 30,
                            label: '${tipPercent.round()}%',
                            onChanged: (value) {
                              setState(() => tipPercent = value);
                            },
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('0%'), Text('30%'),
                            ],
                          ),
                          SizedBox(height: 16),
                          Divider(),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('NUMBER OF PEOPLE',
                                  style: TextStyle(fontWeight: FontWeight.bold,
                                      color: Color(0xFF718096), fontSize: 11)),
                              Row(
                                children: [
                                  IconButton(
                                    onPressed: () {
                                      setState(() {
                                        if (people > 1) people--;
                                      });
                                    },
                                    icon: Icon(Icons.remove_circle_outline),
                                  ),
                                  Text('$people',
                                      style: TextStyle(fontSize: 20,
                                          fontWeight: FontWeight.bold)),
                                  IconButton(
                                    onPressed: () {
                                      setState(() => people++);
                                    },
                                    icon: Icon(Icons.add_circle_outline),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 18),
                  Card(
                    color: Color(0xFF142B4A),
                    child: Padding(
                      padding: EdgeInsets.all(22),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('TOTAL PER PERSON',
                              style: TextStyle(color: Colors.white70,
                                  fontWeight: FontWeight.bold, fontSize: 11)),
                          SizedBox(height: 8),
                          Text(money(totalPerPerson),
                              style: TextStyle(color: Colors.white,
                                  fontSize: 34, fontWeight: FontWeight.bold)),
                          Divider(color: Colors.white24, height: 28),
                          ResultRow(label: 'Tip per person',
                              value: money(tipPerPerson)),
                          SizedBox(height: 10),
                          ResultRow(label: 'Bill per person',
                              value: money(bill / people)),
                          SizedBox(height: 10),
                          ResultRow(label: 'Total bill with tip',
                              value: money(total)),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 14),
                  Text('Test: ₹1,000 + 10% tip, split by 4 = ₹275.00 each',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Color(0xFF718096), fontSize: 12)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class ResultRow extends StatelessWidget {
  final String label;
  final String value;

  ResultRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(child: Text(label,
            style: TextStyle(color: Colors.white70, fontSize: 13))),
        SizedBox(width: 10),
        Text(value,
            style: TextStyle(color: Colors.white,
                fontSize: 14, fontWeight: FontWeight.w600)),
      ],
    );
  }
}
