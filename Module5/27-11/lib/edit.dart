import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:jsoncrud11/main.dart';

class EditData extends StatefulWidget
{
   var pid,pname,pcat,pprice;
   EditData({required this.pid,required this.pname,required this.pcat,required this.pprice});

  @override
  State<EditData> createState() => _EditDataState();
}

class _EditDataState extends State<EditData>
{
  TextEditingController name = TextEditingController();
  TextEditingController category = TextEditingController();
  TextEditingController price = TextEditingController();
  var pn,pc,pp;

  @override
  void initState() {
    super.initState();
    // Initialize the variables from widget properties
    pn = widget.pname;
    pc = widget.pcat;
    pp = widget.pprice;
    
    // Assign to TextEditingController, handling null values safely
    name.text = pn?.toString() ?? "";
    category.text = pc?.toString() ?? "";
    price.text = pp?.toString() ?? "";
  }

  @override
  Widget build(BuildContext context)
  {
    return Scaffold(appBar: AppBar(title: Text("Edit data"),),body: Center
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

          editdata(pn,pc,pp);
        }, child: Text("Edit"))
      ],),
    ),);
  }

  editdata(pn, pc, pp)async
  {
    var url = "https://shivaay.us.cc/hetvi/update.php";
    var resp = await http.post(Uri.parse(url),body:
    {
      "ProductID":widget.pid.toString(),
      "ProductName":pn.toString(),
      "Category":pc.toString(),
      "Price":pp.toString()
    });
    print(resp.body.toString());
    Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) => MyApp()));


  }
}
