import 'package:flutter/material.dart';

class SignupScreen extends StatefulWidget {
  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();
  String? passwordError;

  bool isStrongPassword(String password) {
    final lengthCheck = password.length >= 8;
    final upperCheck = password.contains(RegExp(r'[A-Z]'));
    final lowerCheck = password.contains(RegExp(r'[a-z]'));
    final digitCheck = password.contains(RegExp(r'\d'));
    final specialCheck = password.contains(RegExp(r'[!@#\$&*~]'));
    return lengthCheck && upperCheck && lowerCheck && digitCheck && specialCheck;
  }

  List<String> getPasswordFeedback(String password) {
    List<String> errors = [];
    if (password.length < 8) errors.add('At least 8 chars');
    if (!password.contains(RegExp(r'[A-Z]'))) errors.add('One uppercase letter');
    if (!password.contains(RegExp(r'[a-z]'))) errors.add('One lowercase letter');
    if (!password.contains(RegExp(r'\d'))) errors.add('One digit');
    if (!password.contains(RegExp(r'[!@#\$&*~]'))) errors.add('One special char (!@#\$&*~)');
    return errors;
  }

  Future<void> showAlert(String title, String message, {bool success = true}) {
    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(success ? Icons.check_circle : Icons.error,
                color: success ? Colors.green : Colors.red),
            SizedBox(width: 10),
            Text(title),
          ],
        ),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text('OK', style: TextStyle(color: success ? Colors.green : Colors.red)),
          ),
        ],
      ),
    );
  }

  void handleSignup() async {
    String email = emailController.text.trim();
    String password = passwordController.text;
    String confirm = confirmController.text;
    RegExp emailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@cutmap\.ac\.in$');

    if (!emailRegex.hasMatch(email)) {
      await showAlert('Invalid Email', 'Only cutmap.ac.in emails allowed.', success: false);
      return;
    }
    if (!isStrongPassword(password)) {
      setState(() {
        passwordError = getPasswordFeedback(password).join(', ');
      });
      return;
    }
    if (password != confirm) {
      await showAlert('Password Error', 'Passwords do not match.', success: false);
      return;
    }
    setState(() {
      passwordError = null;
    });

    await showAlert('Success', 'Signup successful! Proceed to login.', success: true);
    Navigator.pushReplacementNamed(context, '/login');

    print('Signup: $email, $password');
    // TODO: Call REST API for signup
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF6F6DE),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 30),
              Text('SIGNUP',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24, letterSpacing: 1)),
              SizedBox(height: 20),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 36),
                child: TextField(
                  controller: emailController,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.email, color: Colors.black),
                    labelText: 'EMAIL ID:',
                    labelStyle: TextStyle(fontWeight: FontWeight.bold),
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.emailAddress,
                ),
              ),
              SizedBox(height: 16),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 36),
                child: TextField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.lock, color: Colors.black),
                    labelText: 'PASSWORD',
                    labelStyle: TextStyle(fontWeight: FontWeight.bold),
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (val) {
                    setState(() {}); // update live feedback
                  },
                ),
              ),
              SizedBox(height: 16),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 36),
                child: TextField(
                  controller: confirmController,
                  obscureText: true,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.lock, color: Colors.black),
                    labelText: 'CONFIRM PASSWORD',
                    labelStyle: TextStyle(fontWeight: FontWeight.bold),
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              if (passwordController.text.isNotEmpty)
                Padding(
                  padding: EdgeInsets.only(top: 8, left: 36),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: getPasswordFeedback(passwordController.text)
                        .map((e) => Text(e, style: TextStyle(color: Colors.red, fontSize: 13)))
                        .toList(),
                  ),
                ),
              if (passwordError != null)
                Padding(
                  padding: EdgeInsets.only(top: 8, left: 36),
                  child: Text(passwordError!,
                      style: TextStyle(color: Colors.red, fontSize: 13)),
                ),
              SizedBox(height: 14),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 90),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: handleSignup,
                    style: ButtonStyle(
                      backgroundColor: MaterialStateProperty.all(Colors.transparent),
                      elevation: MaterialStateProperty.all(0),
                      side: MaterialStateProperty.all(BorderSide(color: Colors.black)),
                      shape: MaterialStateProperty.all(RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      )),
                      foregroundColor: MaterialStateProperty.all(Colors.black),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Text('SIGNUP',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('ALREADY HAVE AN ACCOUNT? ',
                      style: TextStyle(fontWeight: FontWeight.w500)),
                  TextButton(
                    onPressed: () => Navigator.pushNamed(context, '/login'),
                    child: Text('LOGIN', style: TextStyle(color: Colors.blue)),
                  ),
                ],
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
