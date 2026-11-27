import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:jsoncrud11/main.dart';

class AddData extends StatefulWidget
{
  const AddData({super.key});

  @override
  State<AddData> createState() => _AddDataState();
}

class _AddDataState extends State<AddData>
{
  TextEditingController name = TextEditingController();
  TextEditingController category = TextEditingController();
  TextEditingController price = TextEditingController();
  var pn,pc,pp;
  @override
  Widget build(BuildContext context)
  {
    return Scaffold(appBar: AppBar(title: Text("Add data"),),body: Center
      (
      child: Column(children:
      [
        TextFormField(controller:name,decoration: InputDecoration(hintText: "Enter Product Name"),),
        TextFormField(controller:category,decoration: InputDecoration(hintText: "Enter Product Category"),),
        TextFormField(controller:price,decoration: InputDecoration(hintText: "Enter Product Price"),),
        ElevatedButton(onPressed: ()
        {
            pn = name.text.toString();
            pc = category.text.toString();
            pp = price.text.toString();

            addata(pn,pc,pp);
        }, child: Text("Add"))
      ],),
    ),);
  }

  addata(pn, pc, pp)async
  {
      var url = "https://shivaay.us.cc/hetvi/insert.php";
      var resp = await http.post(Uri.parse(url),body:
      {
        "ProductName":pn,
        "Category":pc,
        "Price":pp
      });
      print(resp.body.toString());
      Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) => MyApp()));


  }
}
