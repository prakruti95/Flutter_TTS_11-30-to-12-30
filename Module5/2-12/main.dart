import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

void main()
{
  runApp(MaterialApp(home:MyApp()));
}
class MyApp extends StatefulWidget
{
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp>
{
  TextEditingController pname = TextEditingController();
  TextEditingController pprice = TextEditingController();
  TextEditingController pdes = TextEditingController();
  File _imageFile = File("");
  
  @override
  Widget build(BuildContext context)
  {
    return Scaffold
      (
        appBar: AppBar(title: Text("Upload Data"),),
        body: Center
          (
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column
                (
                  children:
                  [
                    TextField
                      (
                      controller: pname,
                      decoration: InputDecoration(
                        labelText: 'Enter Product Name',
                      ),),
                    TextField(
                      controller: pprice,
                      decoration: InputDecoration(labelText: 'Enter Product Price'),
                      keyboardType: TextInputType.number,
                    ),
                    TextField(
                      controller: pdes,
                      decoration: InputDecoration(labelText: 'Enter Product Description'),
                      keyboardType: TextInputType.number,
                    ),

                    SizedBox(height: 10,),
                    ElevatedButton(onPressed: ()
                    {
                      _pickImage();

                    }, child: Text("Choose Image")),
                    SizedBox(height: 10,),
                    ElevatedButton(onPressed: ()
                    {
                      uploadimage();
                    }, child: Text("Upload Image")),


                  ],
                ),
            ),
          ),
      );
  }

  void _pickImage() async
  {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if(pickedFile!=null)
    {
      setState(()
      {
        _imageFile = File(pickedFile.path);
      });
    }
  }

  void uploadimage()async
  {
    var url = Uri.parse('https://shivaay.us.cc/task/insert.php');

    var resp = http.MultipartRequest('POST', url)
      ..fields['pname'] = pname.text.toString()
      ..fields['pprice'] = pprice.text.toString()
      ..fields['pdes'] = pdes.text.toString()
      ..files.add(await http.MultipartFile.fromPath('pimage', _imageFile.path));

    var response = await resp.send();
    if(response.statusCode==200)
    {
      print('Data uploaded successfully');

    }
    else
    {
      print('Failed to upload data. Error: ${response.statusCode}');
    }
  }
}
