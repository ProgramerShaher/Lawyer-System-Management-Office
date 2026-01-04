import 'package:flutter/material.dart';

class AddCaseScreen extends StatefulWidget {
  @override
  _AddCaseScreenState createState() => _AddCaseScreenState();
}

class _AddCaseScreenState extends State<AddCaseScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _caseNameController = TextEditingController();
  final TextEditingController _clientNameController = TextEditingController();
  final TextEditingController _caseNumberController = TextEditingController();
  final TextEditingController _courtController = TextEditingController();
  final TextEditingController _judgeController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();

  String _status = 'مفتوحة';
  DateTime _selectedDate = DateTime.now();

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null && picked != _selectedDate)
      setState(() {
        _selectedDate = picked;
      });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('إضافة قضية جديدة',
            style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold)),
        centerTitle: true,
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.blue.shade50, Colors.grey.shade100],
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: ListView(
              children: [
                Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('معلومات القضية',
                            style: TextStyle(
                                fontFamily: 'Cairo',
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.blue.shade900)),
                        SizedBox(height: 16),
                        _buildTextField(
                          controller: _caseNameController,
                          label: 'اسم القضية *',
                          icon: Icons.gavel,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'يرجى إدخال اسم القضية';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 12),
                        _buildTextField(
                          controller: _caseNumberController,
                          label: 'رقم القضية *',
                          icon: Icons.numbers,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'يرجى إدخال رقم القضية';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 12),
                        _buildTextField(
                          controller: _clientNameController,
                          label: 'اسم العميل *',
                          icon: Icons.person,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'يرجى إدخال اسم العميل';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 12),
                        _buildTextField(
                          controller: _courtController,
                          label: 'المحكمة *',
                          icon: Icons.account_balance,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'يرجى إدخال اسم المحكمة';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 12),
                        _buildTextField(
                          controller: _judgeController,
                          label: 'اسم القاضي',
                          icon: Icons.people,
                        ),
                        SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: ListTile(
                                title: Text('تاريخ الجلسة',
                                    style: TextStyle(fontFamily: 'Tajawal')),
                                subtitle: Text(
                                    '${_selectedDate.year}-${_selectedDate.month}-${_selectedDate.day}',
                                    style: TextStyle(fontFamily: 'Tajawal')),
                              ),
                            ),
                            IconButton(
                              icon: Icon(Icons.calendar_today,
                                  color: Colors.blue.shade700),
                              onPressed: () => _selectDate(context),
                            ),
                          ],
                        ),
                        SizedBox(height: 12),
                        DropdownButtonFormField<String>(
                          value: _status,
                          decoration: InputDecoration(
                            labelText: 'حالة القضية',
                            labelStyle: TextStyle(fontFamily: 'Tajawal'),
                            border: OutlineInputBorder(),
                            prefixIcon:
                                Icon(Icons.circle, color: Colors.blue.shade700),
                          ),
                          items: <String>['مفتوحة', 'مغلقة', 'مؤجلة']
                              .map<DropdownMenuItem<String>>((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value,
                                  style: TextStyle(fontFamily: 'Tajawal')),
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              _status = newValue!;
                            });
                          },
                        ),
                        SizedBox(height: 12),
                        TextFormField(
                          controller: _notesController,
                          maxLines: 3,
                          decoration: InputDecoration(
                            labelText: 'ملاحظات',
                            labelStyle: TextStyle(fontFamily: 'Tajawal'),
                            border: OutlineInputBorder(),
                            alignLabelWithHint: true,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      // حفظ البيانات
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('تم إضافة القضية بنجاح',
                              style: TextStyle(fontFamily: 'Tajawal')),
                          backgroundColor: Colors.green,
                        ),
                      );
                      Navigator.pop(context);
                    }
                  },
                  child: Text('حفظ القضية',
                      style: TextStyle(
                          fontFamily: 'Tajawal',
                          fontSize: 18,
                          fontWeight: FontWeight.bold)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue.shade700,
                    foregroundColor: Colors.white,
                    minimumSize: Size(double.infinity, 55),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(fontFamily: 'Tajawal'),
        border: OutlineInputBorder(),
        prefixIcon: Icon(icon, color: Colors.blue.shade700),
      ),
      validator: validator,
    );
  }
}
