// import 'package:flutter/material.dart';
// import '../theme/app_theme.dart';
// import 'login_screen.dart';

// class SettingsScreen extends StatefulWidget {
//   const SettingsScreen({Key? key}) : super(key: key);

//   @override
//   _SettingsScreenState createState() => _SettingsScreenState();
// }

// class _SettingsScreenState extends State<SettingsScreen> {
//   void _showLogoutDialog() {
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           title: const Text('تأكيد تسجيل الخروج'),
//           content: const Text('هل أنت متأكد من أنك تريد تسجيل الخروج؟'),
//           actions: [
//             TextButton(
//               onPressed: () {
//                 Navigator.of(context).pop();
//               },
//               child: const Text('إلغاء'),
//             ),
//             TextButton(
//               onPressed: () {
//                 Navigator.of(context).pop();
//                 Navigator.pushReplacement(
//                   context,
//                   MaterialPageRoute(builder: (context) => LoginScreen({this.toggleTheme})),
//                 );
//               },
//               child: const Text('تسجيل الخروج'),
//             ),
//           ],
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
    

//     return Padding(
//       padding: const EdgeInsets.all(16.0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text('الإعدادات', style: Theme.of(context).textTheme.headlineLarge),
//           const SizedBox(height: 20),
//           Card(
//             elevation: 3,
//             child: ListTile(
//               leading: const Icon(Icons.color_lens),
//               title: const Text('المظهر'),
              
//             ),
//           ),
//           Card(
//             elevation: 3,
//             child: ListTile(
//               leading: const Icon(Icons.notifications),
//               title: const Text('الإشعارات'),
//               trailing: Switch(value: true, onChanged: (value) {}),
//             ),
//           ),
//           Card(
//             elevation: 3,
//             child: ListTile(
//               leading: const Icon(Icons.language),
//               title: const Text('اللغة'),
//               trailing: DropdownButton<String>(
//                 value: 'العربية',
//                 items: <String>['العربية', 'English'].map((String value) {
//                   return DropdownMenuItem<String>(
//                     value: value,
//                     child: Text(value),
//                   );
//                 }).toList(),
//                 onChanged: (_) {},
//               ),
//             ),
//           ),
//           Card(
//             elevation: 3,
//             child: ListTile(
//               leading: const Icon(Icons.security),
//               title: const Text('الخصوصية والأمان'),
//               onTap: () {
//                 // الانتقال إلى شاشة الخصوصية
//               },
//             ),
//           ),
//           Card(
//             elevation: 3,
//             child: ListTile(
//               leading: const Icon(Icons.help),
//               title: const Text('المساعدة والدعم'),
//               onTap: () {
//                 // الانتقال إلى شاشة المساعدة
//               },
//             ),
//           ),
//           Card(
//             elevation: 3,
//             child: ListTile(
//               leading: const Icon(Icons.info),
//               title: const Text('عن التطبيق'),
//               onTap: () {
//                 // الانتقال إلى شاشة عن التطبيق
//               },
//             ),
//           ),
//           const SizedBox(height: 20),
//           SizedBox(
//             width: double.infinity,
//             child: ElevatedButton.icon(
//               onPressed: _showLogoutDialog,
//               icon: const Icon(Icons.logout),
//               label: const Text('تسجيل الخروج'),
//               style: ElevatedButton.styleFrom(
//                 iconColor: Colors.green,
//                 padding: const EdgeInsets.symmetric(vertical: 15),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
