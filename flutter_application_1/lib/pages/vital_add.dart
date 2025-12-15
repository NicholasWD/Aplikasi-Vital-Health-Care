import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class AddVitalPage extends StatefulWidget {
  final Map user;
  final Map category;

  AddVitalPage({required this.user, required this.category});

  @override
  _AddVitalPageState createState() => _AddVitalPageState();
}

class _AddVitalPageState extends State<AddVitalPage> {
  final value = TextEditingController();
  final note = TextEditingController();
  DateTime selectedDate = DateTime.now();

  Future save() async {
    final url = Uri.parse("http://pemob-uas-production.up.railway.app/vital/create");

    await http.post(url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "user_id": widget.user["id"],
          "category_id": widget.category["id"],
          "value": value.text,
          "note": note.text,
          "log_date": selectedDate.toString().substring(0, 10)
        }));

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: Text("Add ${widget.category['name']}")),
        body: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              TextField(
                  controller: value,
                  decoration:
                      InputDecoration(labelText: "Value (${widget.category['unit']})")),

              TextField(controller: note, decoration: InputDecoration(labelText: "Note")),

              const SizedBox(height: 20),

              ElevatedButton(onPressed: save, child: Text("Save"))
            ],
          ),
        ));
  }
}
