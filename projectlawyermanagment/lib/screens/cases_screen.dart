import 'package:flutter/material.dart';

class CasesScreen extends StatelessWidget {
  final List<Map<String, String>> cases = List.generate(
      15,
      (index) => {
            'client': 'عميل ${index + 1}',
            'caseNumber': 'C${1000 + index}',
            'date': '2025-09-${(index % 30) + 1}',
            'status': index % 3 == 0
                ? 'مفتوحة'
                : index % 3 == 1
                    ? 'مغلقة'
                    : 'مؤجلة',
          });

  Color getStatusColor(String status) {
    switch (status) {
      case 'مفتوحة':
        return Colors.green.shade700;
      case 'مغلقة':
        return Colors.red.shade700;
      case 'مؤجلة':
        return Colors.orange.shade700;
      default:
        return Colors.grey.shade700;
    }
  }

  IconData getStatusIcon(String status) {
    switch (status) {
      case 'مفتوحة':
        return Icons.lock_open;
      case 'مغلقة':
        return Icons.lock;
      case 'مؤجلة':
        return Icons.schedule;
      default:
        return Icons.gavel;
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
        itemCount: cases.length,
        itemBuilder: (context, index) {
          final c = cases[index];
          final statusColor = getStatusColor(c['status']!);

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
              color: statusColor.withValues(alpha: 2),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(color: statusColor.withValues(alpha: 2)),
              ),
              child: ListTile(
                contentPadding: EdgeInsets.all(16),
                leading: Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(red: 2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(getStatusIcon(c['status']!),
                      color: statusColor, size: 24),
                ),
                title: Text('${c['client']}',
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
                      _buildInfoRow('رقم القضية:', c['caseNumber']!),
                      _buildInfoRow('تاريخ الجلسة:', c['date']!),
                      SizedBox(height: 8),
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: statusColor.withValues(alpha: 1.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text('الحالة: ${c['status']}',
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
