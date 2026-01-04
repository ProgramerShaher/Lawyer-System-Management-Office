import 'package:flutter/material.dart';

class ClientsScreen extends StatelessWidget {
  final List<Map<String, String>> clients = List.generate(
      12,
      (index) => {
            'name': 'عميل ${index + 1}',
            'phone': '77000${index + 10}',
            'email': 'client${index + 1}@mail.com',
            'cases': '${1 + index % 5} قضية',
          });

  final List<Color> avatarColors = [
    Colors.blue.shade700,
    Colors.green.shade700,
    Colors.orange.shade700,
    Colors.purple.shade700,
    Colors.teal.shade700,
    Colors.indigo.shade700,
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.blue.shade50, Colors.grey.shade100],
        ),
      ),
      child: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: clients.length,
        itemBuilder: (context, index) {
          final c = clients[index];
          final colorIndex = index % avatarColors.length;
          final bgColor = avatarColors[colorIndex];

          return Container(
            margin: EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 6,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Card(
              elevation: 0,
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: ListTile(
                contentPadding: EdgeInsets.all(16),
                leading: CircleAvatar(
                  radius: 28,
                  backgroundColor: bgColor.withOpacity(0.2),
                  child: Text(c['name']![0],
                      style: TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: bgColor)),
                ),
                title: Text(c['name']!,
                    style: TextStyle(
                        fontFamily: 'Cairo',
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.blue.shade900)),
                subtitle: Padding(
                  padding: EdgeInsets.only(top: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildInfoRowWithIcon(
                          Icons.phone, 'الهاتف:', c['phone']!),
                      _buildInfoRowWithIcon(
                          Icons.email, 'البريد:', c['email']!),
                      _buildInfoRowWithIcon(
                          Icons.gavel, 'عدد القضايا:', c['cases']!),
                    ],
                  ),
                ),
                trailing: Icon(Icons.arrow_forward_ios,
                    color: Colors.blue.shade700, size: 18),
                onTap: () {},
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildInfoRowWithIcon(IconData icon, String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, size: 16, color: Colors.blue.shade700),
          SizedBox(width: 8),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: TextStyle(
                    fontFamily: 'Tajawal', color: Colors.grey.shade800),
                children: [
                  TextSpan(
                      text: '$label ',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  TextSpan(text: value),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
