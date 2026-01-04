import 'package:flutter/material.dart';

class AppointmentsScreen extends StatelessWidget {
  final List<Map<String, String>> appointments = List.generate(
      12,
      (index) => {
            'client': 'عميل ${index + 1}',
            'case': 'C${1000 + index}',
            'court': 'محكمة ${(index % 5) + 1}',
            'judge': 'القاضي ${(index % 4) + 1}',
            'date': '2025-09-${(index % 30) + 1}',
            'time': '${9 + index % 8}:00',
            'status': index % 3 == 0
                ? 'تمت'
                : index % 3 == 1
                    ? 'لم تتم'
                    : 'مؤجلة',
          });

  Color getStatusColor(String status) {
    switch (status) {
      case 'تمت':
        return Colors.green.shade700;
      case 'لم تتم':
        return Colors.red.shade700;
      case 'مؤجلة':
        return Colors.orange.shade700;
      default:
        return Colors.grey.shade700;
    }
  }

  IconData getStatusIcon(String status) {
    switch (status) {
      case 'تمت':
        return Icons.check_circle;
      case 'لم تتم':
        return Icons.cancel;
      case 'مؤجلة':
        return Icons.pending;
      default:
        return Icons.calendar_today;
    }
  }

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
        itemCount: appointments.length,
        itemBuilder: (context, index) {
          final a = appointments[index];
          final statusColor = getStatusColor(a['status']!);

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
              color: statusColor.withOpacity(0.09),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(color: statusColor.withOpacity(0.3), width: 1),
              ),
              child: ListTile(
                contentPadding: EdgeInsets.all(16),
                leading: Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(getStatusIcon(a['status']!),
                      color: statusColor, size: 24),
                ),
                title: Text('${a['client']}',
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
                      _buildInfoRow('القضية:', a['case']!),
                      _buildInfoRow('المحكمة:', a['court']!),
                      _buildInfoRow('القاضي:', a['judge']!),
                      _buildInfoRow('التاريخ:', '${a['date']} - ${a['time']}'),
                      SizedBox(height: 8),
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: statusColor.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text('الحالة: ${a['status']}',
                            style: TextStyle(
                                fontFamily: 'Tajawal',
                                color: statusColor,
                                fontWeight: FontWeight.bold)),
                      ),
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

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 2),
      child: RichText(
        text: TextSpan(
          style: TextStyle(fontFamily: 'Tajawal', color: Colors.grey.shade800),
          children: [
            TextSpan(
                text: '$label ', style: TextStyle(fontWeight: FontWeight.bold)),
            TextSpan(text: value),
          ],
        ),
      ),
    );
  }
}
