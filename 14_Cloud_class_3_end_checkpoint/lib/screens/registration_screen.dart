import 'package:cloud_class/constants.dart';
import 'package:flutter/material.dart';

import '../components/rounded_button.dart';
import 'package:cloud_class/constants.dart';
import 'package:firebase_auth/firebase_auth.dart';

class RegistrationScreen extends StatefulWidget {
  @override
  _RegistrationScreenState createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _auth = FirebaseAuth.instance;
  String email = '';
  String password = '';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: IconButton(
        icon: Icon(Icons.home),
        color: Colors.blueAccent,
        onPressed: () {
          Navigator.pop(context);
        },
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Hero(
              tag: 'logo',
              child: Container(
                height: 200.0,
                child: Image.asset('images/logo.png'),
              ),
            ),
            SizedBox(
              height: 48.0,
            ),
            TextField(
              onChanged: (value) {
                email = value;
              },
              decoration: kTextFieldDecorator.copyWith(hintText: 'Enter your emaillllll')
            ),
            SizedBox(
              height: 8.0,
            ),
            TextField(
              obscureText: true,
              onChanged: (value) {
                password = value;
              },
              decoration: kTextFieldDecorator.copyWith(hintText: 'Enter you passworddddd')
            ),
            SizedBox(
              height: 24.0,
            ),
            RoundedButton(title: 'Register now', colour: Colors.blueAccent, onPressed: () async{
              // print(email);
              // print(password);
              try{
                final newUser = await _auth.createUserWithEmailAndPassword(email: email, password: password);
                if(newUser!=null){
                  Navigator.pushNamed(context, '/cloud');
                }
              }
              catch(e){
                print(e);
              }
            },),
          ],
        ),
      ),
    );
  }
}
