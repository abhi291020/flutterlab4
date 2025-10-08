import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(EMICalculatorApp());
}

class EMICalculatorApp extends StatelessWidget {
  const EMICalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EMI Calculator',
      debugShowCheckedModeBanner: false,
      home: EMICalculatorScreen(),
    );
  }
}

class EMICalculatorScreen extends StatefulWidget {
  const EMICalculatorScreen({super.key});

  @override
  State<EMICalculatorScreen> createState() => _EMICalculatorScreenState();
}

class _EMICalculatorScreenState extends State<EMICalculatorScreen> {
  final _formKey = GlobalKey<FormState>();

  // Controllers for input fields
  final _loanAmountController = TextEditingController();
  final _interestRateController = TextEditingController();
  final _tenureController = TextEditingController();

  double _emi = 0;
  double _totalInterest = 0;
  bool _isCalculated = false;

  // Function to calculate EMI
  void _calculateEMI() {
    if (_formKey.currentState!.validate()) {
      double P = double.parse(_loanAmountController.text);
      double annualRate = double.parse(_interestRateController.text);
      int N = int.parse(_tenureController.text);

      double R = annualRate / 12 / 100; // Monthly interest rate

      double emi = (P * R * pow(1 + R, N)) / (pow(1 + R, N) - 1);
      double totalPayment = emi * N;
      double totalInterest = totalPayment - P;

      setState(() {
        _emi = emi;
        _totalInterest = totalInterest;
        _isCalculated = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("EMI Calculator"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                // Loan Amount Input
                TextFormField(
                  controller: _loanAmountController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Loan Amount',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter loan amount';
                    }
                    if (double.tryParse(value) == null ||
                        double.parse(value) <= 0) {
                      return 'Enter a valid positive number';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // Interest Rate Input
                TextFormField(
                  controller: _interestRateController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Annual Interest Rate (%)',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter interest rate';
                    }
                    if (double.tryParse(value) == null ||
                        double.parse(value) <= 0) {
                      return 'Enter a valid positive number';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // Loan Tenure Input
                TextFormField(
                  controller: _tenureController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Loan Tenure (in months)',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter loan tenure';
                    }
                    if (int.tryParse(value) == null ||
                        int.parse(value) <= 0) {
                      return 'Enter a valid positive integer';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 25),

                // Calculate Button
                ElevatedButton(
                  onPressed: _calculateEMI,
                  child: const Text(
                    "Calculate EMI",
                    style: TextStyle(fontSize: 18),
                  ),
                ),
                const SizedBox(height: 30),

                // Display Results
                if (_isCalculated) ...[
                  const Text(
                    "Loan Details",
                    style:
                        TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "Loan Amount: ₹${_loanAmountController.text}",
                    style: const TextStyle(fontSize: 16),
                  ),
                  Text(
                    "Monthly EMI: ₹${_emi.toStringAsFixed(2)}",
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  Text(
                    "Total Interest: ₹${_totalInterest.toStringAsFixed(2)}",
                    style: const TextStyle(fontSize: 16),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
