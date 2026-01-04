import 'package:flutter/material.dart';

class ClientListScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Clients")),
      body: Center(child: Text("قائمة العملاء هنا")),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => ClientListScreen()),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
