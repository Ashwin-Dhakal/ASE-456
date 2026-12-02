import 'package:flutter/material.dart';
import 'package:cloud_class/screens/login_screen.dart';
import 'package:cloud_class/main.dart';
import 'package:cloud_class/components/rounded_button.dart';

class WelcomeScreen extends StatefulWidget {
  @override
  _WelcomeScreenState createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Hero(
                  tag: 'logo',
                  child: Container(
                    child: Image.asset('images/logo.png'),
                    height: 10.0,
                  ),
                ),
                // Text(
                //   'Cloud',
                //   style: TextStyle(
                //     fontSize: 45.0,
                //     fontWeight: FontWeight.w900,
                //   ),
                // ),
              ],
            ),
            SizedBox(
              height: 48.0,
            ),
            RoundedButton(title: 'Log In', colour: Colors.lightBlue, onPressed: (){
              Navigator.pushNamed(context, '/login');
            },),
            RoundedButton(title: 'Register', colour: Colors.blueAccent, onPressed: (){
              Navigator.pushNamed(context, '/registration');
            },),
          ],
        ),
      ),
    );
  }
}
