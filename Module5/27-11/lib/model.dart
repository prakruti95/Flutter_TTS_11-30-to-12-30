import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:jsoncrud11/edit.dart';

import 'main.dart';

class Model extends StatelessWidget {
  var list;

  Model({required this.list});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemBuilder: (context, index) {
        return ListTile(

          title: Text(list[index]["ProductName"]),
          subtitle: Column
            (
              children:
              [

                Text(list[index]["Category"]),
                Text(list[index]["Price"]),
              ],
          ),
          trailing: Wrap(children:
          [
            IconButton(onPressed: ()
            {
              Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) => EditData(pid: list[index]["ProductID"], pname: list[index]["ProductName"], pcat: list[index]["Category"], pprice: list[index]["Price"],)));
            }, icon: Icon(Icons.edit)),
            IconButton(onPressed: ()
            {
              var url = "https://shivaay.us.cc/hetvi/delete.php";
              var url2 = Uri.parse(url);
              http.post(url2,body:
              {
                "ProductID":list[index]["ProductID"].toString()
              });
              Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) => MyApp()));
            }, icon: Icon(Icons.delete)),
          ],),

        );
      },
      itemCount: list.length,
    );
  }
}
