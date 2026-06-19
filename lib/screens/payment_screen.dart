import 'package:flutter/material.dart';
import 'order_success_screen.dart';

class PaymentScreen extends StatefulWidget {
  final String address;

  const PaymentScreen({super.key, required this.address});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String selected = "COD";

  Widget buildOption(String title, String value) {
    return ListTile(
      title: Text(title),
      leading: Radio<String>(
        value: value,
        groupValue: selected,
        onChanged: (val) {
          setState(() {
            selected = val!;
          });
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Payment")),

      body: Column(
        children: [
          const SizedBox(height: 20),

          buildOption("Cash on Delivery", "COD"),
          buildOption("UPI Payment", "UPI"),
          buildOption("Credit / Debit Card", "CARD"),

          const Spacer(),

          Padding(
            padding: const EdgeInsets.all(16),
            child: ElevatedButton(
              child: const Text("Place Order"),
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (_) => OrderSuccessScreen(
                      address: widget.address,
                      payment: selected,
                    ),
                  ),
                  (route) => false,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}