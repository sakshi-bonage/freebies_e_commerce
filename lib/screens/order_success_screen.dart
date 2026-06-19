import 'package:flutter/material.dart';
import 'package:freebies_e_commerce/screens/home/home_screen.dart';

class OrderSuccessScreen extends StatelessWidget {
  final String address;
  final String payment;

  const OrderSuccessScreen({
    super.key,
    required this.address,
    required this.payment,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.check_circle, color: Colors.green, size: 100),
            const SizedBox(height: 10),
            const Text(
              "Order Placed Successfully!",
              style: TextStyle(fontSize: 20),
            ),

            const SizedBox(height: 20),

            Text("Delivery To: $address"),
            Text("Payment: $payment"),

            const SizedBox(height: 30),

            ElevatedButton(
              child: const Text("Go to Home"),
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (_) => HomeScreen(userName: "User"),
                  ),
                  (route) => false,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
