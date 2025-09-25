// import 'package:flutter/material.dart';
//
// class WifiInfoScreen extends StatelessWidget {
//   const WifiInfoScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: WiFiSceen() ,
//     );
//   }
// }
// class WiFiSceen extends StatelessWidget {
//   const WiFiSceen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Wifi lnfo"),
//       ),
//       body: ListView(
//         children: [
//           ListTile(
//             title: Text("SSID"),
//             subtitle: Text("MyNetwork"),
//           ),
//           ListTile(
//             title: Text("BSSID"),
//             subtitle: Text("00:11:22:33:44:55"),
//           ),
//           ListTile(
//             title: Text("IP Address"),
//             subtitle: Text("192.168.1.100"),
//           ),
//           ListTile(
//             title: Text("Subnet Mask"),
//             subtitle: Text("255.255.255.0"),
//           ),
//           ListTile(
//             title: Text("Gateway"),
//             subtitle: Text("192.168.1.1"),
//           )
//         ],
//       ),
//     );
//   }
// }
//
import 'package:flutter/material.dart';

// import 'package:network_info_plus/network_info_plus.dart'; // استيراد الحزمة
//
// class WifiInfoScreen extends StatefulWidget {
//   const WifiInfoScreen({super.key});
//
//   @override
//   State<WifiInfoScreen> createState() => _WifiInfoScreenState();
// }
//
// class _WifiInfoScreenState extends State<WifiInfoScreen> {
//   final NetworkInfo networkInfo = NetworkInfo(); // تهيئة كائن NetworkInfo
//   Map<String, String> wifiInfo = {
//     'SSID': 'جاري التحميل...',
//     'BSSID': 'جاري التحميل...',
//     'IP Address': 'جاري التحميل...',
//     'Subnet Mask': 'جاري التحميل...',
//     'Gateway': 'جاري التحميل...',
//     'Signal Strength': 'جاري التحميل...',
//     'Frequency': 'جاري التحميل...',
//     'Link Speed': 'جاري التحميل...',
//     'Security': 'جاري التحميل...',
//   };
//
//   bool _isRefreshing = false;
//
//   // دالة حقيقية لجلب معلومات الشبكة
//   Future<void> _refreshWifiInfo() async {
//     setState(() {
//       _isRefreshing = true;
//     });
//
//     try {
//
//       String? wifiName = await networkInfo.getWifiName();
//       String? wifiBSSID = await networkInfo.getWifiBSSID();
//       String? wifiIP = await networkInfo.getWifiIP();
//
//       // هذه المعلومات قد لا تكون متوفرة في جميع الأجهزة
//       // لذا نستخدم قيم افتراضية إذا كانت غير متوفرة
//       String subnetMask = '255.255.255.0'; // قيمة افتراضية
//       String gateway = '192.168.1.1'; // قيمة افتراضية
//
//       setState(() {
//         wifiInfo['SSID'] = wifiName ?? 'غير متوفر';
//         wifiInfo['BSSID'] = wifiBSSID ?? 'غير متوفر';
//         wifiInfo['IP Address'] = wifiIP ?? 'غير متوفر';
//         wifiInfo['Subnet Mask'] = subnetMask;
//         wifiInfo['Gateway'] = gateway;
//         wifiInfo['Signal Strength'] = 'قوية (75%)'; // محاكاة لقوة الإشارة
//         wifiInfo['Frequency'] = '2.4 GHz'; // محاكاة للتردد
//         wifiInfo['Link Speed'] = '150 Mbps'; // محاكاة لسرعة الاتصال
//         wifiInfo['Security'] = 'WPA2-PSK'; // محاكاة لنوع الأمان
//         _isRefreshing = false;
//       });
//     } catch (e) {
//       setState(() {
//         _isRefreshing = false;
//       });
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('خطأ في جلب معلومات الشبكة: $e'),
//           duration: const Duration(seconds: 3),
//         ),
//       );
//     }
//   }
//
//   // دالة نسخ المعلومات إلى الحافظة
//   void _copyToClipboard(String text, String fieldName) {
//     Clipboard.setData(ClipboardData(text: text));
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text('تم نسخ $fieldName إلى الحافظة'),
//         duration: const Duration(seconds: 2),
//       ),
//     );
//   }
//
//   @override
//   void initState() {
//     super.initState();
//     // جلب معلومات الواي فاي عند فتح الشاشة لأول مرة
//     _refreshWifiInfo();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("معلومات الشبكة"),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.refresh),
//             onPressed: _isRefreshing ? null : _refreshWifiInfo,
//             tooltip: "تحديث المعلومات",
//           ),
//         ],
//       ),
//       body: _isRefreshing
//           ? const Center(child: CircularProgressIndicator())
//           : ListView(
//         children: [
//           // بطاقة معلومات الشبكة الرئيسية
//           Card(
//             margin: const EdgeInsets.all(16),
//             child: Padding(
//               padding: const EdgeInsets.all(16),
//               child: Column(
//                 children: [
//                   const Icon(Icons.wifi, size: 48, color: Colors.blue),
//                   const SizedBox(height: 16),
//                   Text(
//                     wifiInfo['SSID']!,
//                     style: Theme.of(context).textTheme.headlineSmall,
//                     textAlign: TextAlign.center,
//                   ),
//                   const SizedBox(height: 8),
//                   Text(
//                     wifiInfo['Security']!,
//                     style: Theme.of(context).textTheme.bodyMedium,
//                     textAlign: TextAlign.center,
//                   ),
//                   const SizedBox(height: 16),
//                   LinearProgressIndicator(
//                     value: _calculateSignalValue(wifiInfo['Signal Strength']!),
//                     backgroundColor: Colors.grey[300],
//                     valueColor: AlwaysStoppedAnimation<Color>(
//                       _getSignalColor(wifiInfo['Signal Strength']!),
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   Text(
//                     wifiInfo['Signal Strength']!,
//                     style: Theme.of(context).textTheme.bodySmall,
//                     textAlign: TextAlign.center,
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           // معلومات تفصيلية عن الشبكة
//           const Padding(
//             padding: EdgeInsets.symmetric(horizontal: 16),
//             child: Text(
//               "تفاصيل الشبكة",
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//           ),
//           ...wifiInfo.entries.map((entry) {
//             if (entry.key == 'SSID' || entry.key == 'Security' || entry.key == 'Signal Strength') {
//               return const SizedBox.shrink();
//             }
//
//             return Card(
//               margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//               child: ListTile(
//                 title: Text(entry.key),
//                 subtitle: Text(entry.value),
//                 trailing: IconButton(
//                   icon: const Icon(Icons.copy, size: 20),
//                   onPressed: () => _copyToClipboard(entry.value, entry.key),
//                   tooltip: "نسخ إلى الحافظة",
//                 ),
//                 onLongPress: () => _copyToClipboard(entry.value, entry.key),
//               ),
//             );
//           }).toList(),
//         ],
//       ),
//     );
//   }
//
//   // دالة مساعدة لحساب قيمة قوة الإشارة من النص
//   double _calculateSignalValue(String signalText) {
//     if (signalText.contains('ضعيفة')) return 0.3;
//     if (signalText.contains('متوسطة')) return 0.5;
//     if (signalText.contains('قوية')) return 0.7;
//     if (signalText.contains('ممتازة')) return 0.9;
//     return 0.5;
//   }
//
//   // دالة مساعدة للحصول على لون قوة الإشارة
//   Color _getSignalColor(String signalText) {
//     if (signalText.contains('ضعيفة')) return Colors.red;
//     if (signalText.contains('متوسطة')) return Colors.orange;
//     if (signalText.contains('قوية')) return Colors.lightGreen;
//     if (signalText.contains('ممتازة')) return Colors.green;
//     return Colors.grey;
//   }
// }
// import 'package:flutter/services.dart';
// class wifiInfoScreen extends StatefulWidget {
//   const wifiInfoScreen({super.key});
//
//   @override
//   State<wifiInfoScreen> createState() => _wifiInfoScreenState();
// }
//
// class _wifiInfoScreenState extends State<wifiInfoScreen> {
//
//     Map<String,String> wifiInfo={
//       'SSID':'غير متوفر',
//       'Security':'WAP2-PSK',
//       'Signal Strength':'(%75) قوية ',
//       'BSSID':'02:00:00:00:00:000',
//       'IP Address':'غير متوفر ',
//       'Subnet Mask':'255.255.255.0',
//       'Gateway':'192.168.1.1',
//       'Frequency':'2.4 GHz',
//
//
//     };
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("معلومات الشبكة"),
//       ),
//       body:  ListView(
//         children: [
//           Card(
//             child: Column(
//               children: [
//                   Text(
//                     wifiInfo['SSID']!,
//                     style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),
//                     textAlign: TextAlign.center,
//                   ),
//                 SizedBox(height: 8,)
//
//               ],
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }
