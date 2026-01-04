import 'package:flutter/material.dart';

class AddCaseScreen extends StatelessWidget {
  final TextEditingController caseNameController = TextEditingController();
  final TextEditingController clientNameController = TextEditingController();
  final TextEditingController caseNumberController = TextEditingController();
  final TextEditingController courtController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('إضافة قضية جديدة', style: TextStyle(fontFamily: 'Cairo')),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: caseNameController,
              decoration: InputDecoration(
                labelText: 'اسم القضية',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            TextField(
              controller: clientNameController,
              decoration: InputDecoration(
                labelText: 'اسم العميل',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            TextField(
              controller: caseNumberController,
              decoration: InputDecoration(
                labelText: 'رقم القضية',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            TextField(
              controller: courtController,
              decoration: InputDecoration(
                labelText: 'المحكمة',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                // حفظ البيانات ثم العودة
                Navigator.pop(context);
              },
              child: Text('حفظ القضية'),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 50),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
