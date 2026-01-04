import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:justice_hub/screens/AddAppointmentScreen.dart';
import 'package:justice_hub/screens/AddCaseScreen.dart';
import 'package:justice_hub/screens/AddClientScreen.dart';
import 'package:justice_hub/screens/AddInvoiceScreen.dart';
import 'cases_screen.dart';
import 'appointments_screen.dart';
import 'clients_screen.dart';
import 'invoices_screen.dart';
import 'login_screen.dart';
import 'AddAppointmentScreen.dart';
import 'AddCaseScreen.dart';
import 'AddClientScreen.dart';
import 'AddInvoiceScreen.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback toggleTheme;
  HomeScreen({required this.toggleTheme});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    CasesScreen(),
    AppointmentsScreen(),
    ClientsScreen(),
    InvoicesScreen(),
  ];

  void _logout(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.exit_to_app, size: 48, color: Colors.blue.shade700),
              SizedBox(height: 16),
              Text('تسجيل الخروج',
                  style: TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 18,
                      fontWeight: FontWeight.bold)),
              SizedBox(height: 16),
              Text('هل أنت متأكد من تسجيل الخروج؟',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontFamily: 'Tajawal', fontSize: 16)),
              SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        side: BorderSide(color: Colors.grey.shade400),
                      ),
                      child: Text('إلغاء',
                          style: TextStyle(
                              color: Colors.grey.shade700,
                              fontFamily: 'Tajawal')),
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  LoginScreen(toggleTheme: widget.toggleTheme)),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 12),
                        backgroundColor: Colors.blue.shade700,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text('تأكيد',
                          style: TextStyle(fontFamily: 'Tajawal')),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showAddDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.add_circle_outline,
                  size: 48, color: Colors.blue.shade700),
              SizedBox(height: 10),
              Text('إضافة جديد',
                  style: TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 18,
                      fontWeight: FontWeight.bold)),
              SizedBox(height: 20),
              _buildAddOption(
                context,
                icon: Icons.gavel,
                style: TextStyle(color: Colors.blue),
                title: 'قضية جديدة',
                color: const Color.fromARGB(255, 63, 1, 232),
                screen: AddCaseScreen(),
              ),
              _buildAddOption(
                context,
                style: TextStyle(color: Colors.blue),
                icon: Icons.calendar_today,
                title: 'جلسة جديدة',
                color: Colors.green.shade700,
                screen: AddAppointmentScreen(),
              ),
              _buildAddOption(
                context,
                style: TextStyle(color: Colors.blue),
                icon: Icons.person_add,
                title: 'عميل جديد',
                color: Colors.orange.shade700,
                screen: AddClientScreen(),
              ),
              _buildAddOption(
                context,
                icon: Icons.receipt,
                title: 'فاتورة جديدة',
                color: Colors.purple.shade700,
                style: TextStyle(color: Colors.red, fontSize: 10),
                screen: AddInvoiceScreen(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAddOption(
    BuildContext context, {
    required IconData icon,
    required String title,
    required TextStyle style,
    required Color color,
    required Widget screen,
  }) {
    return ListTile(
      leading: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 3),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: color, size: 22),
      ),
      title: Text(title, style: TextStyle(fontFamily: 'Tajawal')),
      trailing:
          Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey.shade600),
      onTap: () {
        Navigator.pop(context);
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => screen),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('نظام إدارة أعمال المحامي',
            style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold)),
        centerTitle: true,
        elevation: 2,
        leading: IconButton(
          icon: Icon(Icons.account_circle, size: 28), // أيقونة الملف الشخصي
          onPressed: () {
            // يمكنك إضافة شاشة الملف الشخصي هنا لاحقاً
          },
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.logout_outlined, size: 24), // أيقونة الخروج
            onPressed: () => _logout(context),
            tooltip: 'تسجيل الخروج',
          ),
          IconButton(
            icon: Icon(Icons.brightness_4_outlined, size: 24),
            onPressed: widget.toggleTheme,
            tooltip: 'تبديل المظهر',
          )
        ],
      ),
      body: _screens[_currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          child: BottomNavigationBar(
            currentIndex: _currentIndex,
            selectedItemColor: Colors.blue.shade800,
            unselectedItemColor: Colors.grey.shade600,
            selectedLabelStyle: TextStyle(fontFamily: 'Tajawal', fontSize: 12),
            unselectedLabelStyle:
                TextStyle(fontFamily: 'Tajawal', fontSize: 12),
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.white,
            elevation: 10,
            onTap: (index) => setState(() => _currentIndex = index),
            items: [
              BottomNavigationBarItem(
                  icon: FaIcon(FontAwesomeIcons.gavel, size: 20),
                  label: 'القضايا'),
              BottomNavigationBarItem(
                  icon: FaIcon(FontAwesomeIcons.calendar, size: 20),
                  label: 'الجلسات'),
              BottomNavigationBarItem(
                  icon: FaIcon(FontAwesomeIcons.users, size: 20),
                  label: 'العملاء'),
              BottomNavigationBarItem(
                  icon: FaIcon(FontAwesomeIcons.receipt, size: 20),
                  label: 'الفواتير'),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddDialog(context),
        child: Icon(Icons.add_circle_outlined, size: 28),
        backgroundColor: const Color.fromARGB(255, 3, 220, 72),
        elevation: 4,
        tooltip: 'إضافة جديد',
      ),
    );
  }
}
