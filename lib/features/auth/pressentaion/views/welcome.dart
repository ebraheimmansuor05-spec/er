import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/function/navigation.dart';
import 'package:flutter_application_1/core/utils/appassets.dart';
import 'package:flutter_application_1/core/widget/costem-botn.dart';

class Welcome extends StatelessWidget {
  const Welcome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: ListView(
            children: [
              SizedBox(height: 100),
              SizedBox(
                height: 350,
                width: 350,
                child: Image.asset(Assets.imdgesDress),
              ),
              SizedBox(height: 50),
              CostemBotn(
                text: 'Create New Account',
                color: Colors.teal,
                onPressed: () {
                  castomnaveget(context, '/SignUP');
                },
              ),
              SizedBox(height: 30),
              Costemoutlinbtn1(
                text: 'login',
                color: Colors.teal,
                onPressed: () {
                  castomnaveget(context, '/Login');
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
