import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool rememberMe = false;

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

  void login() async {
    String email = emailController.text.trim();
    String password = passwordController.text;

    RegExp emailRegex = RegExp(r"^[a-zA-Z0-9._%+-]+@cutmap\.ac\.in$");
    if (!emailRegex.hasMatch(email)) {
      await showAlert('Invalid Email', 'Only cutmap.ac.in email IDs are allowed.', success: false);
      return;
    }

    if (email.isNotEmpty && password.isNotEmpty) {
      print('Login success. Email: $email');
      await showAlert('Welcome', 'Login successful!', success: true);
      Future.delayed(Duration(milliseconds: 500), () {
        Navigator.pushReplacementNamed(context, '/home');
      });
    } else {
      await showAlert('Login Failed', 'Please try again.', success: false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF6F6DE),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 20),
              Text('LOGIN',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24, letterSpacing: 1)),
              SizedBox(height: 20),
              CircleAvatar(
                backgroundColor: Colors.transparent,
                backgroundImage: AssetImage('assets/logo.jpg'),
                radius: 65,
              ),
              SizedBox(height: 32),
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
                ),
              ),
              Row(
                children: [
                  SizedBox(width: 36),
                  Checkbox(
                    value: rememberMe,
                    onChanged: (v) => setState(() => rememberMe = v!),
                    activeColor: Colors.black,
                  ),
                  Text('Remember Me', style: TextStyle(fontSize: 14, fontStyle: FontStyle.italic)),
                  Spacer(),
                  TextButton(
                    onPressed: () {},
                    child: Text('FORGOT PASSWORD?', style: TextStyle(fontSize: 13, color: Colors.blue)),
                  ),
                  SizedBox(width: 36),
                ],
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 75, vertical: 10),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: login,
                    style: ButtonStyle(
                      backgroundColor: MaterialStateProperty.resolveWith((_) => Colors.transparent),
                      elevation: MaterialStateProperty.all(0),
                      side: MaterialStateProperty.all(BorderSide(color: Colors.black, width: 2)),
                      shape: MaterialStateProperty.all(RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4))),
                      foregroundColor: MaterialStateProperty.all(Colors.black),
                    ),
                    child: Text(
                      'LOGIN',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 16),
              Text('NO ACCOUNT?', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
              GestureDetector(
                onTap: () {
                  Navigator.pushNamed(context, '/signup');
                },
                child: Text('SIGNUP',
                    style: TextStyle(
                        fontSize: 14,
                        color: Colors.blue,
                        decoration: TextDecoration.underline)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
