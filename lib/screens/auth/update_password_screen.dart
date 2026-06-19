import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login_screen.dart';

class UpdatePasswordScreen extends StatefulWidget {
  const UpdatePasswordScreen({super.key});

  @override
  State<UpdatePasswordScreen> createState() => _UpdatePasswordScreenState();
}

class _UpdatePasswordScreenState extends State<UpdatePasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  bool hidePassword = true;
  bool hideConfirmPassword = true;

  Future<void> savePassword() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_password', newPasswordController.text);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Password updated successfully")),
    );
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: w * 0.06, vertical: h * 0.02),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back_ios),
                ),

                SizedBox(height: h * 0.04),

                Text(
                  "Update Password",
                  style: TextStyle(fontSize: w * 0.08, fontWeight: FontWeight.bold),
                ),

                SizedBox(height: h * 0.015),

                Text(
                  "Enter your new password to continue using Mega Mall.",
                  style: TextStyle(color: Colors.grey, fontSize: w * 0.035),
                ),

                SizedBox(height: h * 0.04),

                Text("New Password", style: TextStyle(fontSize: w * 0.035)),
                SizedBox(height: h * 0.01),

                TextFormField(
                  controller: newPasswordController,
                  obscureText: hidePassword,
                  validator: (value) {
                    if (value == null || value.isEmpty) return "Enter new password";
                    if (value.length < 6) return "Minimum 6 characters";
                    return null;
                  },
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.grey.shade100,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(hidePassword ? Icons.visibility_off : Icons.visibility),
                      onPressed: () => setState(() => hidePassword = !hidePassword),
                    ),
                  ),
                ),

                SizedBox(height: h * 0.025),

                Text("Confirm New Password", style: TextStyle(fontSize: w * 0.035)),
                SizedBox(height: h * 0.01),

                TextFormField(
                  controller: confirmPasswordController,
                  obscureText: hideConfirmPassword,
                  validator: (value) {
                    if (value != newPasswordController.text) return "Passwords do not match";
                    return null;
                  },
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.grey.shade100,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(hideConfirmPassword ? Icons.visibility_off : Icons.visibility),
                      onPressed: () => setState(() => hideConfirmPassword = !hideConfirmPassword),
                    ),
                  ),
                ),

                SizedBox(height: h * 0.05),

                SizedBox(
                  width: double.infinity,
                  height: h * 0.065,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) savePassword();
                    },
                    child: Text("Save Update", style: TextStyle(fontSize: w * 0.04)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
