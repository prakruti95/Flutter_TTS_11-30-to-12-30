import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:jsoncrud11/signin.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup>
{
  TextEditingController name = TextEditingController();
  TextEditingController surname = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController pass = TextEditingController();
  TextEditingController mobileno = TextEditingController();
  TextEditingController gender = TextEditingController();
  var n,s,e,p,m,g;
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text("Signup"),),body: Center
      (
      child: Column
        (
        children:
        [
          TextFormField(controller: name,decoration: InputDecoration(hintText: "Enter Name"),),
          TextFormField(controller: surname,decoration: InputDecoration(hintText: "Enter Surname")),
          TextFormField(controller: email,decoration: InputDecoration(hintText: "Enter Email")),
          TextFormField(controller: pass,decoration: InputDecoration(hintText: "Enter Pass")),
          TextFormField(controller: mobileno,decoration: InputDecoration(hintText: "Enter Mobile")),
          TextFormField(controller: gender,decoration: InputDecoration(hintText: "Enter Gender")),
          ElevatedButton(onPressed: ()
          {
            n = name.text.toString();
            s = surname.text.toString();
            e = email.text.toString();
            p = pass.text.toString();
            m = mobileno.text.toString();
            g = gender.text.toString();

            signupdata(n,s,e,p,m,g);

          }, child: Text("Signup")),
          TextButton(onPressed: ()
          {
            Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) => Signin()));
          }, child: Text("Do you want to Signin?"))
        ],
      ),
    ),);
  }

  void signupdata(n, s, e, p, m, g)async
  {
    var url = "https://shivaay.us.cc/hetvi/signup.php";
    var url2 = Uri.parse(url);
    var resp = await http.post(url2,body:
    {
        "name":n,
        "surname":s,
        "email":e,
        "pass":p,
        "mobileno":m,
        "gender":g
    });

    print(resp.body.toString());
    Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) => Signin()));
  }
}
