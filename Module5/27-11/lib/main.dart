import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:jsoncrud11/signin.dart';

import 'add.dart';
import 'model.dart';

void main()
{
  runApp(MaterialApp(home:Signin()));
}
class MyApp extends StatefulWidget
{
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp>
{
  @override
  Widget build(BuildContext context)
  {
    return Scaffold
      (
      appBar: AppBar(title: Text("JSON API"),),
      body: FutureBuilder
        (
          future: getdata(),
          builder:(context,snapshot)
          {
              if(snapshot.hasError)
              {
                print("No Internet");
              }
              if(snapshot.hasData)
              {
                  return Model(list: snapshot.data);
              }
              return CircularProgressIndicator();
          }
        ),
      floatingActionButton: FloatingActionButton(onPressed: (){
        Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) => AddData()));
      },child: Icon(Icons.add),),
    );
  }

   Future<dynamic>getdata() async
  {
    var url = "https://shivaay.us.cc/hetvi/view.php";
    var url2 = Uri.parse(url);
    var resp = await http.get(url2);
    return jsonDecode(resp.body);
  }
}
