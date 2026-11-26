import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:jsoncrud11/signup.dart';

import 'main.dart';

class Signin extends StatefulWidget {
  const Signin({super.key});

  @override
  State<Signin> createState() => _SignupState();
}

class _SignupState extends State<Signin>
{
  TextEditingController email = TextEditingController();
  TextEditingController pass = TextEditingController();
  var e,p;
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text("Signin"),),body: Center
      (
      child: Column
        (
        children:
        [

          TextFormField(controller: email,decoration: InputDecoration(hintText: "Enter Email")),
          TextFormField(controller: pass,decoration: InputDecoration(hintText: "Enter Pass")),

          ElevatedButton(onPressed: ()
          {

            e = email.text.toString();
            p = pass.text.toString();


            signindata(e,p);

          }, child: Text("Signup")),
          TextButton(onPressed: ()
          {
            Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) => Signup()));
          }, child: Text("Do you want to Signup?"))
        ],
      ),
    ),);
  }

  void signindata(e, p,)async
  {
    var url = "https://shivaay.us.cc/hetvi/signin.php";
    var url2 = Uri.parse(url);
    var resp = await http.post(url2,body:
    {

      "email":e,
      "pass":p,

    });

    var data = json.decode(resp.body);
    if(data==0)
    {
      print("Login Fail");
    }
    else
    {
      print("Login Success");
      Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) => MyApp()));

    }

  }
}
