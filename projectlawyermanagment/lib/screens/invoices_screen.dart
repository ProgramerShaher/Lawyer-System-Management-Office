import 'package:flutter/material.dart';

class InvoicesScreen extends StatelessWidget {
  final List<Map<String, String>> invoices = List.generate(
      15,
      (index) => {
            'invoiceNumber': 'INV${1000 + index}',
            'client': 'عميل ${index + 1}',
            'amount': '${(index + 1) * 150} ريال',
            'status': index % 2 == 0 ? 'مدفوعة' : 'غير مدفوعة',
            'date': '2025-09-${(index % 30) + 1}',
          });

  Color getStatusColor(String status) {
    return status == 'مدفوعة' ? Colors.green.shade700 : Colors.red.shade700;
  }

  IconData getStatusIcon(String status) {
    return status == 'مدفوعة' ? Icons.payment : Icons.payment_outlined;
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
        itemCount: invoices.length,
        itemBuilder: (context, index) {
          final inv = invoices[index];
          final statusColor = getStatusColor(inv['status']!);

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
                  child: Icon(getStatusIcon(inv['status']!),
                      color: statusColor, size: 24),
                ),
                title: Text('الفاتورة: ${inv['invoiceNumber']}',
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
                      _buildInfoRow('العميل:', inv['client']!),
                      _buildInfoRow('المبلغ:', inv['amount']!),
                      _buildInfoRow('التاريخ:', inv['date']!),
                      SizedBox(height: 8),
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: statusColor.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text('الحالة: ${inv['status']}',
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
