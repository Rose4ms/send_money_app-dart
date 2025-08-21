import 'package:flutter/material.dart';
import 'dart:async';

void main() {
  runApp(SendMoneyApp());
}

class SendMoneyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Send Money App',
      theme: ThemeData(primarySwatch: Colors.green),
      home: SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// ---------------- SPLASH SCREEN ----------------
class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.account_balance_wallet,
                color: Colors.white, size: 100),
            SizedBox(height: 20),
            Text(
              "Send Money App",
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------- LOGIN PAGE ----------------
class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  String username = '';
  String password = '';

  void _login() {
    if (_formKey.currentState!.validate()) {
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          pageBuilder: (_, __, ___) => SendMoneyPage(),
          transitionsBuilder: (_, animation, __, child) {
            return SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(1, 0),
                end: Offset.zero,
              ).animate(animation),
              child: child,
            );
          },
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextFormField(
                decoration: InputDecoration(labelText: "Username"),
                validator: (value) =>
                    value == null || value.isEmpty ? "Enter username" : null,
                onChanged: (value) => username = value,
              ),
              TextFormField(
                decoration: InputDecoration(labelText: "Password"),
                obscureText: true,
                validator: (value) =>
                    value == null || value.isEmpty ? "Enter password" : null,
                onChanged: (value) => password = value,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: _login,
                child: Text("Login"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------- SEND MONEY PAGE ----------------
class SendMoneyPage extends StatefulWidget {
  @override
  _SendMoneyPageState createState() => _SendMoneyPageState();
}

class _SendMoneyPageState extends State<SendMoneyPage> {
  final _formKey = GlobalKey<FormState>();
  String recipient = '';
  double amount = 0.0;
  String paymentMethod = 'Mpesa';
  bool isFavorite = false;
  bool showSuccess = false;

  final List<String> paymentMethods = ['Mpesa', 'PayPal', 'Bank'];

  void _sendMoney() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        showSuccess = true;
      });

      // Hide success after 3 sec
      Future.delayed(Duration(seconds: 3), () {
        if (mounted) {
          setState(() {
            showSuccess = false;
          });
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Send Money")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    decoration: InputDecoration(labelText: "Recipient Name"),
                    validator: (value) =>
                        value == null || value.isEmpty ? "Enter a name" : null,
                    onChanged: (value) => recipient = value,
                  ),
                  TextFormField(
                    decoration: InputDecoration(labelText: "Amount"),
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Enter amount";
                      }
                      final num? parsed = num.tryParse(value);
                      if (parsed == null || parsed <= 0) {
                        return "Enter a valid positive number";
                      }
                      return null;
                    },
                    onChanged: (value) => amount = double.tryParse(value) ?? 0.0,
                  ),
                  SizedBox(height: 10),
                  DropdownButtonFormField(
                    value: paymentMethod,
                    items: paymentMethods
                        .map((method) =>
                            DropdownMenuItem(value: method, child: Text(method)))
                        .toList(),
                    onChanged: (value) =>
                        setState(() => paymentMethod = value.toString()),
                    decoration: InputDecoration(labelText: "Payment Method"),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Mark as Favorite"),
                      Switch(
                        value: isFavorite,
                        onChanged: (value) =>
                            setState(() => isFavorite = value),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: _sendMoney,
                    child: Text("Send Money"),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            // Success Animation
            AnimatedOpacity(
              opacity: showSuccess ? 1.0 : 0.0,
              duration: Duration(milliseconds: 600),
              child: Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.green.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(Icons.check_circle, color: Colors.green, size: 28),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        "Money sent successfully 🎉",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
