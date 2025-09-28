//import 'package:flutter/material.dart';
// //
// // class WifiInfoScreen extends StatelessWidget {
// //   const WifiInfoScreen({super.key});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return MaterialApp(
// //       debugShowCheckedModeBanner: false,
// //       home: WiFiSceen() ,
// //     );
// //   }
// // }
// // class WiFiSceen extends StatelessWidget {
// //   const WiFiSceen({super.key});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: Text("Wifi lnfo"),
// //       ),
// //       body: ListView(
// //         children: [
// //           ListTile(
// //             title: Text("SSID"),
// //             subtitle: Text("MyNetwork"),
// //           ),
// //           ListTile(
// //             title: Text("BSSID"),
// //             subtitle: Text("00:11:22:33:44:55"),
// //           ),
// //           ListTile(
// //             title: Text("IP Address"),
// //             subtitle: Text("192.168.1.100"),
// //           ),
// //           ListTile(
// //             title: Text("Subnet Mask"),
// //             subtitle: Text("255.255.255.0"),
// //           ),
// //           ListTile(
// //             title: Text("Gateway"),
// //             subtitle: Text("192.168.1.1"),
// //           )
// //         ],
// //       ),
// //     );
// //   }
// // }
// //
// //import 'package:flutter/material.dart';
//
// // import 'package:network_info_plus/network_info_plus.dart'; // استيراد الحزمة
// //
// // class WifiInfoScreen extends StatefulWidget {
// //   const WifiInfoScreen({super.key});
// //
// //   @override
// //   State<WifiInfoScreen> createState() => _WifiInfoScreenState();
// // }
// //
// // class _WifiInfoScreenState extends State<WifiInfoScreen> {
// //   final NetworkInfo networkInfo = NetworkInfo(); // تهيئة كائن NetworkInfo
// //   Map<String, String> wifiInfo = {
// //     'SSID': 'جاري التحميل...',
// //     'BSSID': 'جاري التحميل...',
// //     'IP Address': 'جاري التحميل...',
// //     'Subnet Mask': 'جاري التحميل...',
// //     'Gateway': 'جاري التحميل...',
// //     'Signal Strength': 'جاري التحميل...',
// //     'Frequency': 'جاري التحميل...',
// //     'Link Speed': 'جاري التحميل...',
// //     'Security': 'جاري التحميل...',
// //   };
// //
// //   bool _isRefreshing = false;
// //
// //   // دالة حقيقية لجلب معلومات الشبكة
// //   Future<void> _refreshWifiInfo() async {
// //     setState(() {
// //       _isRefreshing = true;
// //     });
// //
// //     try {
// //
// //       String? wifiName = await networkInfo.getWifiName();
// //       String? wifiBSSID = await networkInfo.getWifiBSSID();
// //       String? wifiIP = await networkInfo.getWifiIP();
// //
// //       // هذه المعلومات قد لا تكون متوفرة في جميع الأجهزة
// //       // لذا نستخدم قيم افتراضية إذا كانت غير متوفرة
// //       String subnetMask = '255.255.255.0'; // قيمة افتراضية
// //       String gateway = '192.168.1.1'; // قيمة افتراضية
// //
// //       setState(() {
// //         wifiInfo['SSID'] = wifiName ?? 'غير متوفر';
// //         wifiInfo['BSSID'] = wifiBSSID ?? 'غير متوفر';
// //         wifiInfo['IP Address'] = wifiIP ?? 'غير متوفر';
// //         wifiInfo['Subnet Mask'] = subnetMask;
// //         wifiInfo['Gateway'] = gateway;
// //         wifiInfo['Signal Strength'] = 'قوية (75%)'; // محاكاة لقوة الإشارة
// //         wifiInfo['Frequency'] = '2.4 GHz'; // محاكاة للتردد
// //         wifiInfo['Link Speed'] = '150 Mbps'; // محاكاة لسرعة الاتصال
// //         wifiInfo['Security'] = 'WPA2-PSK'; // محاكاة لنوع الأمان
// //         _isRefreshing = false;
// //       });
// //     } catch (e) {
// //       setState(() {
// //         _isRefreshing = false;
// //       });
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         SnackBar(
// //           content: Text('خطأ في جلب معلومات الشبكة: $e'),
// //           duration: const Duration(seconds: 3),
// //         ),
// //       );
// //     }
// //   }
// //
// //   // دالة نسخ المعلومات إلى الحافظة
// //   void _copyToClipboard(String text, String fieldName) {
// //     Clipboard.setData(ClipboardData(text: text));
// //     ScaffoldMessenger.of(context).showSnackBar(
// //       SnackBar(
// //         content: Text('تم نسخ $fieldName إلى الحافظة'),
// //         duration: const Duration(seconds: 2),
// //       ),
// //     );
// //   }
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     // جلب معلومات الواي فاي عند فتح الشاشة لأول مرة
// //     _refreshWifiInfo();
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text("معلومات الشبكة"),
// //         actions: [
// //           IconButton(
// //             icon: const Icon(Icons.refresh),
// //             onPressed: _isRefreshing ? null : _refreshWifiInfo,
// //             tooltip: "تحديث المعلومات",
// //           ),
// //         ],
// //       ),
// //       body: _isRefreshing
// //           ? const Center(child: CircularProgressIndicator())
// //           : ListView(
// //         children: [
// //           // بطاقة معلومات الشبكة الرئيسية
// //           Card(
// //             margin: const EdgeInsets.all(16),
// //             child: Padding(
// //               padding: const EdgeInsets.all(16),
// //               child: Column(
// //                 children: [
// //                   const Icon(Icons.wifi, size: 48, color: Colors.blue),
// //                   const SizedBox(height: 16),
// //                   Text(
// //                     wifiInfo['SSID']!,
// //                     style: Theme.of(context).textTheme.headlineSmall,
// //                     textAlign: TextAlign.center,
// //                   ),
// //                   const SizedBox(height: 8),
// //                   Text(
// //                     wifiInfo['Security']!,
// //                     style: Theme.of(context).textTheme.bodyMedium,
// //                     textAlign: TextAlign.center,
// //                   ),
// //                   const SizedBox(height: 16),
// //                   LinearProgressIndicator(
// //                     value: _calculateSignalValue(wifiInfo['Signal Strength']!),
// //                     backgroundColor: Colors.grey[300],
// //                     valueColor: AlwaysStoppedAnimation<Color>(
// //                       _getSignalColor(wifiInfo['Signal Strength']!),
// //                     ),
// //                   ),
// //                   const SizedBox(height: 8),
// //                   Text(
// //                     wifiInfo['Signal Strength']!,
// //                     style: Theme.of(context).textTheme.bodySmall,
// //                     textAlign: TextAlign.center,
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           ),
// //           // معلومات تفصيلية عن الشبكة
// //           const Padding(
// //             padding: EdgeInsets.symmetric(horizontal: 16),
// //             child: Text(
// //               "تفاصيل الشبكة",
// //               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
// //             ),
// //           ),
// //           ...wifiInfo.entries.map((entry) {
// //             if (entry.key == 'SSID' || entry.key == 'Security' || entry.key == 'Signal Strength') {
// //               return const SizedBox.shrink();
// //             }
// //
// //             return Card(
// //               margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
// //               child: ListTile(
// //                 title: Text(entry.key),
// //                 subtitle: Text(entry.value),
// //                 trailing: IconButton(
// //                   icon: const Icon(Icons.copy, size: 20),
// //                   onPressed: () => _copyToClipboard(entry.value, entry.key),
// //                   tooltip: "نسخ إلى الحافظة",
// //                 ),
// //                 onLongPress: () => _copyToClipboard(entry.value, entry.key),
// //               ),
// //             );
// //           }).toList(),
// //         ],
// //       ),
// //     );
// //   }
// //
// //   // دالة مساعدة لحساب قيمة قوة الإشارة من النص
// //   double _calculateSignalValue(String signalText) {
// //     if (signalText.contains('ضعيفة')) return 0.3;
// //     if (signalText.contains('متوسطة')) return 0.5;
// //     if (signalText.contains('قوية')) return 0.7;
// //     if (signalText.contains('ممتازة')) return 0.9;
// //     return 0.5;
// //   }
// //
// //   // دالة مساعدة للحصول على لون قوة الإشارة
// //   Color _getSignalColor(String signalText) {
// //     if (signalText.contains('ضعيفة')) return Colors.red;
// //     if (signalText.contains('متوسطة')) return Colors.orange;
// //     if (signalText.contains('قوية')) return Colors.lightGreen;
// //     if (signalText.contains('ممتازة')) return Colors.green;
// //     return Colors.grey;
// //   }
// // }
// //========================================================================
// // import 'package:flutter/services.dart';
// // class wifiInfoScreen extends StatefulWidget {
// //   const wifiInfoScreen({super.key});
// //
// //   @override
// //   State<wifiInfoScreen> createState() => _wifiInfoScreenState();
// // }
// //
// // class _wifiInfoScreenState extends State<wifiInfoScreen> {
// //
// //     Map<String,String> wifiInfo={
// //       'SSID':'غير متوفر',
// //       'Security':'WAP2-PSK',
// //       'Signal Strength':'(%75) قوية ',
// //       'BSSID':'02:00:00:00:00:000',
// //       'IP Address':'غير متوفر ',
// //       'Subnet Mask':'255.255.255.0',
// //       'Gateway':'192.168.1.1',
// //       'Frequency':'2.4 GHz',
// //
// //
// //     };
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: Text("معلومات الشبكة"),
// //       ),
// //       body:  ListView(
// //         children: [
// //           Card(
// //             child: Column(
// //               children: [
// //                   Text(
// //                     wifiInfo['SSID']!,
// //                     style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),
// //                     textAlign: TextAlign.center,
// //                   ),
// //                 SizedBox(height: 8,)
// //
// //               ],
// //             ),
// //           )
// //         ],
// //       ),
// //     );
// //   }
// // }
// import 'dart:async';
// import 'package:flutter/material.dart';
// //import 'package:flutter/services.dart';
//
// import 'package:permission_handler/permission_handler.dart';
// import 'package:charts_flutter/flutter.dart' as charts;
//
//
// class WifiInfoScreen extends StatefulWidget {
//   const WifiInfoScreen({super.key});
//
//   @override
//   State<WifiInfoScreen> createState() => _WifiInfoScreenState();
// }
//
// class _WifiInfoScreenState extends State<WifiInfoScreen> {
//
//   Map<String, String> wifiInfo = {
//     'SSID': 'جاري التحميل...',
//     'Security': 'WPA2-PSK',
//     'Signal Strength': 'جاري القياس...',
//     'BSSID': 'جاري التحميل...',
//     'IP Address': 'جاري التحميل...',
//     'Subnet Mask': '255.255.255.0',
//     'Gateway': '192.168.1.1',
//     'Frequency': '2.4 GHz / 5 GHz',
//     'Link Speed': 'جاري القياس...',
//   };
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("معلومات الشبكة"),
//       ),
//       body:  ListView(
//         children: [
//           Card(
//             margin: EdgeInsets.all(16),
//             child: Column(
//               children: [
//                 Text(
//                   wifiInfo['SSID']!,
//                   style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),
//                   textAlign: TextAlign.center,
//                 ),
//                 SizedBox(height: 8),
//                 Text("متصل بالشبكة"),
//
//
//               ],
//             ),
//           ),
//           Padding(
//             padding: EdgeInsets.all(16),
//             child: Text("تفاصيل الشبكة",style: TextStyle(fontSize: 18),),
//
//           ),
//           for (var enter in wifiInfo.entries)
//             Card(
//               margin: EdgeInsets.symmetric(horizontal: 16,vertical: 4),
//               child: ListTile(
//                 title: Text(enter.key),
//                 subtitle: Text(enter.value),
//
//               ),
//
//             )
//
//         ],
//       ),
//     );
//   }
// }
//
//
// //
// //   bool _isRefreshing = false;
// //   bool _isConnected = false;
// //   bool _hasPermissions = false;
// //   List<Map<String, String>> _savedNetworks = [];
// //   List<double> _signalHistory = [];
// //   Timer? _autoRefreshTimer;
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     _initializeApp();
// //   }
// //
// //   Future<void> _initializeApp() async {
// //     await _requestPermissions();
// //     await _refreshInfo();
// //     _startAutoRefresh();
// //   }
// //
// //   Future<void> _requestPermissions() async {
// //     final status = await Permission.location.request();
// //     setState(() {
// //       _hasPermissions = status.isGranted;
// //     });
// //   }
// //
// //   Future<void> _refreshInfo() async {
// //     if (!_hasPermissions) {
// //       await _requestPermissions();
// //       if (!_hasPermissions) {
// //         ScaffoldMessenger.of(c).showSnackBar(
// //           const SnackBar(content: Text('يجب منح إذن الموقع للحصول على معلومات الشبكة')),
// //         );
// //         return;
// //       }
// //     }
// //
// //     setState(() {
// //       _isRefreshing = true;
// //     });
// //
// //     try {
// //       String? wifiName = await _wifiInfo.getWifiName();
// //       String? wifiBSSID = await _wifiInfo.getWifiBSSID();
// //       String? wifiIP = await _wifiInfo.getWifiIP();
// //       String? linkSpeed = await _wifiInfo.getWifiLinkSpeed();
// //       String? rssi = await _wifiInfo.getWifiRSSI();
// //
// //       _isConnected = wifiName != null &&
// //           wifiName != 'null' &&
// //           wifiName.isNotEmpty &&
// //           wifiName != '<unknown ssid>' &&
// //           wifiIP != null &&
// //           wifiIP.isNotEmpty;
// //
// //       if (_isConnected) {
// //         String signalStrength = _calculateRealSignalStrength(rssi);
// //
// //         setState(() {
// //           wifiInfo['SSID'] = wifiName!;
// //           wifiInfo['BSSID'] = wifiBSSID ?? 'غير معروف';
// //           wifiInfo['IP Address'] = wifiIP!;
// //           wifiInfo['Signal Strength'] = signalStrength;
// //           wifiInfo['Link Speed'] = linkSpeed != null ? '$linkSpeed Mbps' : 'غير معروف';
// //           _isRefreshing = false;
// //         });
// //
// //         // تحديث تاريخ الإشارة للرسم البياني
// //         _updateSignalHistory(rssi);
// //       } else {
// //         setState(() {
// //           wifiInfo['SSID'] = 'غير متصل';
// //           wifiInfo['BSSID'] = 'غير متوفر';
// //           wifiInfo['IP Address'] = 'غير متوفر';
// //           wifiInfo['Signal Strength'] = 'غير متوفر';
// //           wifiInfo['Link Speed'] = 'غير متوفر';
// //           _isRefreshing = false;
// //         });
// //       }
// //     } catch (e) {
// //       setState(() {
// //         wifiInfo['SSID'] = 'خطأ في الاتصال';
// //         _isRefreshing = false;
// //         _isConnected = false;
// //       });
// //     }
// //   }
// //
// //   String _calculateRealSignalStrength(String? rssi) {
// //     if (rssi == null || rssi.isEmpty) return 'غير معروف';
// //
// //     try {
// //       int rssiValue = int.parse(rssi);
// //       if (rssiValue >= -50) return 'ممتازة ($rssi dBm)';
// //       if (rssiValue >= -60) return 'قوية ($rssi dBm)';
// //       if (rssiValue >= -70) return 'جيدة ($rssi dBm)';
// //       if (rssiValue >= -80) return 'ضعيفة ($rssi dBm)';
// //       return 'ضعيفة جداً ($rssi dBm)';
// //     } catch (e) {
// //       return 'غير معروف';
// //     }
// //   }
// //
// //   void _updateSignalHistory(String? rssi) {
// //     if (rssi == null || rssi.isEmpty) return;
// //
// //     try {
// //       int rssiValue = int.parse(rssi);
// //       // تحويل RSSI إلى قيمة بين 0 و 1 (للتقدير البصري)
// //       double signalValue = ((rssiValue + 100) / 50).clamp(0.0, 1.0);
// //
// //       setState(() {
// //         _signalHistory.add(signalValue);
// //         if (_signalHistory.length > 20) {
// //           _signalHistory.removeAt(0);
// //         }
// //       });
// //     } catch (e) {
// //       // تجاهل الخطأ في تحويل القيمة
// //     }
// //   }
// //
// //   void _startAutoRefresh() {
// //     _autoRefreshTimer = Timer.periodic(const Duration(seconds: 10), (timer) {
// //       if (!_isRefreshing && _isConnected) {
// //         _refreshInfo();
// //       }
// //     });
// //   }
// //
// //   void _saveCurrentNetwork() {
// //     if (_isConnected && wifiInfo['SSID'] != 'غير متصل') {
// //       setState(() {
// //         _savedNetworks.add(Map.from(wifiInfo));
// //       });
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         const SnackBar(content: Text('تم حفظ الشبكة في المفضلة')),
// //       );
// //     } else {
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         const SnackBar(content: Text('لا يوجد اتصال لحفظه')),
// //       );
// //     }
// //   }
// //
// //   void _showSavedNetworks(BuildContext context) {
// //     showDialog(
// //       context: context,
// //       builder: (context) => AlertDialog(
// //         title: const Text('الشبكات المحفوظة'),
// //         content: SizedBox(
// //           width: double.maxFinite,
// //           child: ListView.builder(
// //             shrinkWrap: true,
// //             itemCount: _savedNetworks.length,
// //             itemBuilder: (context, index) {
// //               var network = _savedNetworks[index];
// //               return ListTile(
// //                 leading: const Icon(Icons.wifi),
// //                 title: Text(network['SSID'] ?? 'غير معروف'),
// //                 subtitle: Text('الإشارة: ${network['Signal Strength']}'),
// //                 onTap: () {
// //                   Navigator.pop(context);
// //                   // يمكن إضافة وظيفة الاتصال بالشبكة هنا لاحقاً
// //                 },
// //                 trailing: IconButton(
// //                   icon: const Icon(Icons.delete, color: Colors.red),
// //                   onPressed: () {
// //                     setState(() {
// //                       _savedNetworks.removeAt(index);
// //                     });
// //                     Navigator.pop(context);
// //                     ScaffoldMessenger.of(context).showSnackBar(
// //                       const SnackBar(content: Text('تم حذف الشبكة')),
// //                     );
// //                   },
// //                 ),
// //               );
// //             },
// //           ),
// //         ),
// //         actions: [
// //           TextButton(
// //             onPressed: () => Navigator.pop(context),
// //             child: const Text('إغلاق'),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// //
// //   void _copyToClipboard(String text, String fieldName) {
// //     if (text == 'غير متوفر' || text == 'غير متصل' || text.contains('جاري التحميل')) {
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         SnackBar(content: Text('لا يوجد محتوى لنسخه في $fieldName')),
// //       );
// //       return;
// //     }
// //
// //     Clipboard.setData(ClipboardData(text: text));
// //     ScaffoldMessenger.of(context).showSnackBar(
// //       SnackBar(content: Text('تم نسخ $fieldName إلى الحافظة')),
// //     );
// //   }
// //
// //   void _showNetworkDetails(BuildContext context) {
// //     showModalBottomSheet(
// //       context: context,
// //       builder: (context) => Container(
// //         padding: const EdgeInsets.all(16),
// //         child: Column(
// //           mainAxisSize: MainAxisSize.min,
// //           children: [
// //             const Text(
// //               'معلومات تفصيلية عن الشبكة',
// //               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
// //             ),
// //             const SizedBox(height: 16),
// //             ...wifiInfo.entries.map((entry) => Padding(
// //               padding: const EdgeInsets.symmetric(vertical: 4),
// //               child: Row(
// //                 children: [
// //                   Text(
// //                     '${entry.key}: ',
// //                     style: const TextStyle(fontWeight: FontWeight.bold),
// //                   ),
// //                   Expanded(child: Text(entry.value)),
// //                 ],
// //               ),
// //             )).toList(),
// //             const SizedBox(height: 16),
// //             ElevatedButton(
// //               onPressed: () => Navigator.pop(context),
// //               child: const Text('إغلاق'),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// //
// //   double _calculateSignalValue(String signalText) {
// //     if (signalText.contains('ممتازة')) return 0.9;
// //     if (signalText.contains('قوية')) return 0.75;
// //     if (signalText.contains('جيدة')) return 0.5;
// //     if (signalText.contains('ضعيفة')) return 0.3;
// //     if (signalText.contains('ضعيفة جداً')) return 0.1;
// //     return 0.5;
// //   }
// //
// //   Color _getSignalColor(String signalText) {
// //     if (signalText.contains('ممتازة')) return Colors.green;
// //     if (signalText.contains('قوية')) return Colors.lightGreen;
// //     if (signalText.contains('جيدة')) return Colors.orange;
// //     if (signalText.contains('ضعيفة')) return Colors.red;
// //     return Colors.grey;
// //   }
// //
// //   @override
// //   void dispose() {
// //     _autoRefreshTimer?.cancel();
// //     super.dispose();
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text("معلومات الشبكة"),
// //         backgroundColor: _isConnected ? Colors.green : Colors.orange,
// //         actions: [
// //           if (_savedNetworks.isNotEmpty)
// //             IconButton(
// //               icon: const Icon(Icons.bookmark),
// //               onPressed: () => _showSavedNetworks(context),
// //               tooltip: 'الشبكات المحفوظة',
// //             ),
// //           IconButton(
// //             icon: const Icon(Icons.save),
// //             onPressed: _saveCurrentNetwork,
// //             tooltip: 'حفظ الشبكة الحالية',
// //           ),
// //           IconButton(
// //             icon: Stack(
// //               children: [
// //                 _isRefreshing
// //                     ? const CircularProgressIndicator(
// //                   valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
// //                   strokeWidth: 2,
// //                 )
// //                     : const Icon(Icons.refresh),
// //                 if (!_hasPermissions)
// //                   Positioned(
// //                     right: 0,
// //                     top: 0,
// //                     child: Container(
// //                       padding: const EdgeInsets.all(2),
// //                       decoration: const BoxDecoration(
// //                         color: Colors.red,
// //                         shape: BoxShape.circle,
// //                       ),
// //                       child: const Icon(Icons.warning, size: 10, color: Colors.white),
// //                     ),
// //                   ),
// //               ],
// //             ),
// //             onPressed: _isRefreshing ? null : _refreshInfo,
// //             tooltip: _hasPermissions ? "تحديث المعلومات" : "إذن الموقع مطلوب",
// //           ),
// //         ],
// //       ),
// //       body: _isRefreshing
// //           ? const Center(child: CircularProgressIndicator())
// //           : ListView(
// //         children: [
// //           // البطاقة الرئيسية التفاعلية
// //           Card(
// //             margin: const EdgeInsets.all(16),
// //             child: InkWell(
// //               onTap: () => _showNetworkDetails(context),
// //               onLongPress: _saveCurrentNetwork,
// //               child: Padding(
// //                 padding: const EdgeInsets.all(16),
// //                 child: Column(
// //                   children: [
// //                     Row(
// //                       children: [
// //                         Icon(
// //                           _isConnected ? Icons.wifi : Icons.wifi_off,
// //                           color: _isConnected
// //                               ? _getSignalColor(wifiInfo['Signal Strength']!)
// //                               : Colors.orange,
// //                           size: 32,
// //                         ),
// //                         const SizedBox(width: 12),
// //                         Expanded(
// //                           child: Column(
// //                             crossAxisAlignment: CrossAxisAlignment.start,
// //                             children: [
// //                               Text(
// //                                 wifiInfo['SSID']!,
// //                                 style: const TextStyle(
// //                                   fontSize: 18,
// //                                   fontWeight: FontWeight.bold,
// //                                 ),
// //                               ),
// //                               Text(
// //                                 _isConnected ? 'متصل بالشبكة' : 'غير متصل',
// //                                 style: TextStyle(
// //                                   color: _isConnected ? Colors.green : Colors.orange,
// //                                 ),
// //                               ),
// //                             ],
// //                           ),
// //                         ),
// //                         Chip(
// //                           label: Text(wifiInfo['Security']!),
// //                           backgroundColor: Colors.blue[50],
// //                         ),
// //                       ],
// //                     ),
// //                     const SizedBox(height: 16),
// //
// //                     if (_isConnected) ...[
// //                       LinearProgressIndicator(
// //                         value: _calculateSignalValue(wifiInfo['Signal Strength']!),
// //                         backgroundColor: Colors.grey[300],
// //                         valueColor: AlwaysStoppedAnimation<Color>(
// //                           _getSignalColor(wifiInfo['Signal Strength']!),
// //                         ),
// //                       ),
// //                       const SizedBox(height: 8),
// //                       Text(
// //                         wifiInfo['Signal Strength']!,
// //                         style: TextStyle(
// //                           fontSize: 16,
// //                           fontWeight: FontWeight.bold,
// //                           color: _getSignalColor(wifiInfo['Signal Strength']!),
// //                         ),
// //                       ),
// //                       const SizedBox(height: 8),
// //                       if (wifiInfo['Link Speed'] != 'غير معروف')
// //                         Text(
// //                           'السرعة: ${wifiInfo['Link Speed']}',
// //                           style: const TextStyle(fontSize: 14, color: Colors.grey),
// //                         ),
// //                     ] else ...[
// //                       const SizedBox(height: 16),
// //                       const Text(
// //                         'غير متصل بأي شبكة Wi-Fi',
// //                         style: TextStyle(color: Colors.orange),
// //                       ),
// //                       if (!_hasPermissions) ...[
// //                         const SizedBox(height: 8),
// //                         const Text(
// //                           'يحتاج التطبيق إلى إذن الموقع',
// //                           style: TextStyle(color: Colors.red, fontSize: 12),
// //                         ),
// //                       ],
// //                     ],
// //                   ],
// //                 ),
// //               ),
// //             ),
// //           ),
// //
// //           // الرسم البياني لتاريخ الإشارة (يظهر فقط عند الاتصال)
// //           if (_isConnected && _signalHistory.length > 1) ...[
// //             Card(
// //               margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
// //               child: Padding(
// //                 padding: const EdgeInsets.all(16),
// //                 child: Column(
// //                   children: [
// //                     const Text(
// //                       'تغير قوة الإشارة مع الوقت',
// //                       style: TextStyle(fontWeight: FontWeight.bold),
// //                     ),
// //                     const SizedBox(height: 8),
// //                     SizedBox(
// //                       height: 80,
// //                       child: CustomPaint(
// //                         painter: _SignalHistoryPainter(_signalHistory),
// //                       ),
// //                     ),
// //                     const SizedBox(height: 4),
// //                     const Text(
// //                       'الأحدث ←',
// //                       style: TextStyle(fontSize: 10, color: Colors.grey),
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //             ),
// //           ],
// //
// //           // معلومات تفصيلية (تظهر فقط عند الاتصال)
// //           if (_isConnected) ...[
// //             const Padding(
// //               padding: EdgeInsets.fromLTRB(16, 8, 16, 8),
// //               child: Text(
// //                 "تفاصيل الشبكة",
// //                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
// //               ),
// //             ),
// //
// //             ...wifiInfo.entries.map((entry) {
// //               if (entry.key == 'SSID' || entry.key == 'Security' || entry.key == 'Signal Strength') {
// //                 return const SizedBox.shrink();
// //               }
// //
// //               return Card(
// //                 margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
// //                 child: ListTile(
// //                   title: Text(entry.key),
// //                   subtitle: Text(entry.value),
// //                   trailing: IconButton(
// //                     icon: const Icon(Icons.copy, size: 18),
// //                     onPressed: () => _copyToClipboard(entry.value, entry.key),
// //                     tooltip: "نسخ إلى الحافظة",
// //                   ),
// //                   onLongPress: () => _copyToClipboard(entry.value, entry.key),
// //                 ),
// //               );
// //             }).toList(),
// //           ] else ...[
// //             // رسالة عند عدم الاتصال
// //             Card(
// //               margin: const EdgeInsets.all(16),
// //               child: Padding(
// //                 padding: const EdgeInsets.all(24),
// //                 child: Column(
// //                   children: [
// //                     Icon(
// //                       Icons.wifi_off,
// //                       size: 64,
// //                       color: Colors.orange[300],
// //                     ),
// //                     const SizedBox(height: 16),
// //                     const Text(
// //                       'غير متصل بأي شبكة Wi-Fi',
// //                       style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
// //                       textAlign: TextAlign.center,
// //                     ),
// //                     const SizedBox(height: 8),
// //                     const Text(
// //                       'يرجى الاتصال بشبكة Wi-Fi لعرض المعلومات التفصيلية',
// //                       textAlign: TextAlign.center,
// //                     ),
// //                     if (!_hasPermissions) ...[
// //                       const SizedBox(height: 16),
// //                       ElevatedButton(
// //                         onPressed: _requestPermissions,
// //                         child: const Text('منح إذن الموقع'),
// //                       ),
// //                     ],
// //                   ],
// //                 ),
// //               ),
// //             ),
// //           ],
// //         ],
// //       ),
// //     );
// //   }
// // }
// //
// // // رسام الرسم البياني البسيط
// // class _SignalHistoryPainter extends CustomPainter {
// //   final List<double> signalHistory;
// //
// //   _SignalHistoryPainter(this.signalHistory);
// //
// //   @override
// //   void paint(Canvas canvas, Size size) {
// //     if (signalHistory.length < 2) return;
// //
// //     final paint = Paint()
// //       ..color = Colors.blue
// //       ..strokeWidth = 2
// //       ..style = PaintingStyle.stroke;
// //
// //     final pointPaint = Paint()
// //       ..color = Colors.blue
// //       ..style = PaintingStyle.fill;
// //
// //     final path = Path();
// //     double xStep = size.width / (signalHistory.length - 1);
// //
// //     // رسم الخط
// //     for (int i = 0; i < signalHistory.length; i++) {
// //       double x = i * xStep;
// //       double y = size.height - (signalHistory[i] * size.height);
// //
// //       if (i == 0) {
// //         path.moveTo(x, y);
// //       } else {
// //         path.lineTo(x, y);
// //       }
// //
// //       // رسم النقاط
// //       canvas.drawCircle(Offset(x, y), 2, pointPaint);
// //     }
// //
// //     canvas.drawPath(path, paint);
// //   }
// //
// //   @override
// //   bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
// // // }
// import 'package:flutter/material.dart';
//
// import 'package:network_info_plus/network_info_plus.dart';
//
// class WifiInfoScreen extends StatefulWidget {
//   const WifiInfoScreen({super.key});
//
//   @override
//   State<WifiInfoScreen> createState() => _WifiInfoScreenState();
// }
//
// class _WifiInfoScreenState extends State<WifiInfoScreen> {
//   final NetworkInfo networkInfo = NetworkInfo();
//
//   Map<String, String> wifiInfo = {
//     'SSID': 'جاري التحميل...',
//     'Security': 'WPA2-PSK',
//     'Signal Strength': 'جاري القياس...',
//     'BSSID': 'جاري التحميل...',
//     'IP Address': 'جاري التحميل...',
//     'Subnet Mask': '255.255.255.0',
//     'Gateway': '192.168.1.1',
//     'Frequency': '2.4 GHz / 5 GHz',
//     'Link Speed': 'جاري القياس...',
//   };
//   bool _isRefreshing = false;
//   bool _isConnacted = false;
//   Future<void> _refreshwifiinfo() async {
//     setState(() {
//       _isRefreshing = true;
//     });
//     try {
//       String? wifiName = await networkInfo.getWifiName();
//       String? wifiBSSID = await networkInfo.getWifiBSSID();
//       String? wifiIP = await networkInfo.getWifiIP();
//       _isConnacted =
//           wifiName != null &&
//           wifiName != 'null' &&
//           wifiName.isNotEmpty &&
//           wifiIP != null;
//       if(_isConnacted){
//         setState(() {
//           wifiInfo['SSID']= wifiName!;
//           wifiInfo['BSSID']=wifiBSSID ?? 'غير معروف';
//           wifiInfo['IP Address']=wifiIP!;
//           wifiInfo['Signal Strength']=_getRealisticSignal();
//           _isRefreshing=false;
//         });
//
//       }
//       else{
//         setState(() {
//           wifiInfo['SSID']= 'غير متصل ';
//           wifiInfo['BSSID']= 'غير معروف';
//           wifiInfo['IP Address']='غير متوفر';
//           wifiInfo['Signal Strength']='غير متوفر';
//           _isRefreshing=false;
//       });
//     } catch (e) {
//         setState(() {
//
//           wifiInfo['SSID']='خطا بالاتصال';
//           _isRefreshing=false;
//           _isRefreshing=false;
//
//         });
//         }
//
//     }
//     String _getRealisticSignal(){
//       final strengths=[ 'ممتازة(%90)','قوية(%75)',
//       'متوسطة(%50)',
//     'ضعيفة(%30)',];
//       return strengths[DateTime.now().microsecond % strengths.length];
//     }
//
//
//     // await Future.delayed(Duration(seconds: 2));
//     // setState(() {
//     //   wifiInfo['Signal Strength'] = [
//     //     'قوية(%75)',
//     //     'متوسطة(%50)',
//     //     'ضعيفة(%30)',
//     //   ][DateTime.now().second % 3];
//     //   _isRefreshing = false;
//     // });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("معلومات الشبكة"),
//         actions: [
//           IconButton(
//             icon: Icon(Icons.refresh),
//             onPressed: _isRefreshing ? null : _refreshwifiinfo,
//             tooltip: "تحديث المعلومات",
//           ),
//         ],
//       ),
//       body: _isRefreshing
//           ? Center(child: CircularProgressIndicator())
//           : ListView(
//               children: [
//                 Card(
//                   margin: EdgeInsets.all(16),
//                   child: Column(
//                     children: [
//                       Text(
//                         wifiInfo['SSID']!,
//                         style: TextStyle(
//                           fontSize: 20,
//                           fontWeight: FontWeight.bold,
//                         ),
//                         textAlign: TextAlign.center,
//                       ),
//                       const SizedBox(height: 8),
//                       Text("متصل بالشبكة"),
//                       const SizedBox(height: 16),
//                       LinearProgressIndicator(
//                         value: _calculateSignalValue(
//                           wifiInfo['signal Strength']!,
//                         ),
//                         backgroundColor: Colors.grey[300],
//                         valueColor: AlwaysStoppedAnimation<Color>(
//                           _getSignalColor(wifiInfo['Signal Strength']!),
//                         ),
//                       ),
//                       SizedBox(height: 8),
//                       Text(wifiInfo['signal Strength']!),
//                     ],
//                   ),
//                 ),
//                 Padding(
//                   padding: EdgeInsets.all(16),
//                   child: Text("تفاصيل الشبكة", style: TextStyle(fontSize: 18)),
//                 ),
//                 for (var enter in wifiInfo.entries)
//                   Card(
//                     margin: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
//                     child: ListTile(
//                       title: Text(enter.key),
//                       subtitle: Text(enter.value),
//                     ),
//                   ),
//               ],
//             ),
//     );
//   }
//
//   double _calculateSignalValue(String signalText) {
//     if (signalText.contains('ضعيفة')) return 0.3;
//     if (signalText.contains('متوسطة')) return 0.5;
//     if (signalText.contains('قوية')) return 0.75;
//     return 0.5;
//   }
//
//   Color _getSignalColor(String signalText) {
//     if (signalText.contains('ضعيفة')) return Colors.red;
//     if (signalText.contains('متوسطة')) return Colors.orange;
//     if (signalText.contains('قوية')) return Colors.green;
//     return Colors.blue;
//   }
// }
//
//
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:network_info_plus/network_info_plus.dart';
//
// class WifiInfoScreen extends StatefulWidget {
//   const WifiInfoScreen({super.key});
//
//   @override
//   State<WifiInfoScreen> createState() => _WifiInfoScreenState();
// }
//
// class _WifiInfoScreenState extends State<WifiInfoScreen> {
//
//   final NetworkInfo networkInfo = NetworkInfo();
//
//   Map<String, String> wifiInfo = {
//     'SSID': 'جاري التحميل...',
//     'BSSID': 'جاري التحميل...',
//     'IP Address': 'جاري التحميل...',
//     'Signal Strength': 'جاري القياس...',
//     'Gateway': '192.168.1.1',
//     'Subnet Mask': '255.255.255.0',
//     'Frequency': '2.4 GHz',
//   };
//
//   bool _isRefreshing = false;
//   bool _isConnected = false;
//
//   Future<void> _refreshWifiInfo() async {
//     setState(() {
//       _isRefreshing = true;
//     });
//
//     try {
//       // جلب المعلومات الحقيقية
//       String? wifiName = await networkInfo.getWifiName();
//       String? wifiBSSID = await networkInfo.getWifiBSSID();
//       String? wifiIP = await networkInfo.getWifiIP();
//
//       // التحقق من الاتصال                                يعني هل القيمة فارغة
//       _isConnected =
//           wifiName != null &&
//           wifiName != 'null' &&
//           wifiName.isNotEmpty &&
//           wifiIP != null;
//
//       if (_isConnected) {
//         setState(() {
//           wifiInfo['SSID'] = wifiName!;
//           wifiInfo['BSSID'] = wifiBSSID ?? 'غير معروف';
//           wifiInfo['IP Address'] = wifiIP!;
//           wifiInfo['Signal Strength'] = _getRealisticSignalStrength();
//           _isRefreshing = false;
//         });
//       } else {
//         setState(() {
//           wifiInfo['SSID'] = 'غير متصل';
//           wifiInfo['BSSID'] = 'غير متوفر';
//           wifiInfo['IP Address'] = 'غير متوفر';
//           wifiInfo['Signal Strength'] = 'غير متوفر';
//           _isRefreshing = false;
//         });
//       }
//     } catch (e) {//التقط الخطاء
//       setState(() {                               //eمتغير نعمل به معلومات الخطاء
//         wifiInfo['SSID'] = 'خطأ في الاتصال';
//         _isRefreshing = false;
//         _isConnected = false;
//       });
//     }
//   }
//
//   // محاكاة واقعية لقوة الإشارة (لأن network_info_plus لا يوفر RSSI مباشرة)
//   String _getRealisticSignalStrength() {
//     final strengths = [
//       'ضعيفة (30%)',
//       'متوسطة (50%)',
//       'قوية (75%)',
//       'ممتازة (90%)',
//     ];
//     return strengths[DateTime.now().millisecond % strengths.length];
//   }
// //دالة النسخ من نوع
//   void _copyToClipboard(String text, String fieldName) {
//     if (text == 'غير متوفر' ||
//         text == 'غير متصل' ||                  //التحقق من النص
//         text.contains('جاري التحميل')) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('لا يوجد محتوى لنسخه في $fieldName')),
//       );
//       return;
//     }
// //نشاء كان جديد
//     Clipboard.setData(ClipboardData(text: text));
//     ScaffoldMessenger.of(
//       context,
//     ).showSnackBar(SnackBar(content: Text('تم نسخ $fieldName إلى الحافظة')));
//   }
// //دالة تستدعي مرة واحدة
//   @override
//   void initState() {
//     super.initState();
//     _refreshWifiInfo();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("معلومات الشبكة"),//استخدمنا عامل شرطي
//         backgroundColor: _isConnected ? Colors.green : Colors.orange,
//         actions: [//قائمت ازرار
//           IconButton(
//             icon: _isConnected
//                 ? Icon(Icons.wifi, color: Colors.white)
//                 :  Icon(Icons.wifi_off, color: Colors.white),
//             onPressed: null,
//           ),
//           IconButton(
//             icon: _isRefreshing
//                 ? const CircularProgressIndicator(
//                     valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
//                     strokeWidth: 2,
//                   )
//                 : const Icon(Icons.refresh),
//             onPressed: _isRefreshing ? null : _refreshWifiInfo,
//           ),
//         ],
//       ),
//       body: _isRefreshing
//           ? const Center(child: CircularProgressIndicator())
//           : ListView(
//               children: [
//                 // البطاقة الرئيسية
//                 Card(
//                   margin: const EdgeInsets.all(16),
//                   color: _isConnected ? Colors.green[50] : Colors.orange[50],
//                   child: Padding(
//                     padding: const EdgeInsets.all(16),
//                     child: Column(
//                       children: [
//                         Icon(
//                           _isConnected ? Icons.wifi : Icons.wifi_off,
//                           size: 48,
//                           color: _isConnected ? Colors.green : Colors.orange,
//                         ),
//                         const SizedBox(height: 16),
//                         Text(
//                           _isConnected ? 'متصل بالشبكة' : 'غير متصل',
//                           style: TextStyle(
//                             fontSize: 18,
//                             fontWeight: FontWeight.bold,
//                             color: _isConnected ? Colors.green : Colors.orange,
//                           ),
//                         ),
//                         const SizedBox(height: 8),
//                         Text(
//                           wifiInfo['SSID']!,
//                           style: const TextStyle(fontSize: 16),
//                         ),
//                         if (_isConnected) ...[
//                           const SizedBox(height: 16),
//                           LinearProgressIndicator(
//                             value: _calculateSignalValue(
//                               wifiInfo['Signal Strength']!,
//                             ),
//                             backgroundColor: Colors.grey[300],
//                             valueColor: AlwaysStoppedAnimation<Color>(
//                               _getSignalColor(wifiInfo['Signal Strength']!),
//                             ),
//                           ),
//                           const SizedBox(height: 8),
//                           Text(wifiInfo['Signal Strength']!),
//                         ],
//                       ],
//                     ),
//                   ),
//                 ),
//
//                 // المعلومات التفصيلية (تظهر فقط عند الاتصال)
//                 if (_isConnected) ...[
//                   const Padding(
//                     padding: EdgeInsets.all(16),
//                     child: Text(
//                       "تفاصيل الشبكة",
//                       style: TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                   for (var enter in wifiInfo.entries)
//                     Card(
//                       margin: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
//                       child: ListTile(
//                         title: Text(enter.key),
//                         subtitle: Text(enter.value),
//                       ),
//                     ),
//                   //             ...wifiInfo.entries.map((entry) {
//                   //               if (entry.key == 'SSID' || entry.key == 'Signal Strength') {
//                   //                 return const SizedBox.shrink();
//                   //               }
//                   //
//                   //               return Card(
//                   //                 margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
//                   //                 child: ListTile(
//                   //                   title: Text(entry.key),
//                   //                   subtitle: Text(entry.value),
//                   //                   trailing: IconButton(
//                   //                     icon: const Icon(Icons.copy, size: 20),
//                   //                     onPressed: () => _copyToClipboard(entry.value, entry.key),
//                   //                   ),
//                   //                   onLongPress: () => _copyToClipboard(entry.value, entry.key),
//                   //                 ),
//                   //               );
//                   //             }).toList(),
//                 ] else ...[
//                   // رسالة عند عدم الاتصال
//                   const Padding(
//                     padding: EdgeInsets.all(32),
//                     child: Column(
//                       children: [
//                         Icon(Icons.wifi_off, size: 64, color: Colors.orange),
//                         SizedBox(height: 16),
//                         Text(
//                           'غير متصل بأي شبكة Wi-Fi',
//                           style: TextStyle(
//                             fontSize: 18,
//                             fontWeight: FontWeight.bold,
//                           ),
//                           textAlign: TextAlign.center,
//                         ),
//                         SizedBox(height: 8),
//                         Text(
//                           'يرجى الاتصال بشبكة Wi-Fi لعرض المعلومات',
//                           textAlign: TextAlign.center,
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ],
//             ),
//     );
//   }
//
//   double _calculateSignalValue(String signalText) {
//     if (signalText.contains('ضعيفة')) return 0.3;
//     if (signalText.contains('متوسطة')) return 0.5;
//     if (signalText.contains('قوية')) return 0.75;
//     if (signalText.contains('ممتازة')) return 0.9;
//     return 0.5;
//   }
//
//   Color _getSignalColor(String signalText) {
//     if (signalText.contains('ضعيفة')) return Colors.red;
//     if (signalText.contains('متوسطة')) return Colors.orange;
//     if (signalText.contains('قوية')) return Colors.green;
//     if (signalText.contains('ممتازة')) return Colors.green;
//     return Colors.blue;
//   }
// }
class WifiInfoScreen extends StatelessWidget {
  const WifiInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: _WifiInfoScreen(),
    );
  }
}
class _WifiInfoScreen extends StatefulWidget {
  const _WifiInfoScreen({super.key});


  @override
  State<_WifiInfoScreen> createState() => _WifiInfoScreenState();
}

class _WifiInfoScreenState extends State<_WifiInfoScreen> {
  String nid='';
  String bssid='';
  String ip='';
  String get='';
  String sub='';
  String ls='';
  String fr='';
  String sec='';
  String sst='';

  final    Map<String, String> wifiInfo = const {
    'SSID': 'جاري التحميل...',
    'BSSID': 'جاري التحميل...',
    'IP Address': 'جاري التحميل...',
    'Subnet Mask': 'جاري التحميل...',
    'Gateway': 'جاري التحميل...',
    'Signal Strength': 'جاري التحميل...',
    'Frequency': 'جاري التحميل...',
    'Link Speed': 'جاري التحميل...',
    'Security': 'جاري التحميل...',
  };
  Future<void>getNetworkInfo() async{
            final info=NetworkInfo();
            final wifiName= await info.getWifiName();
            final wifiBSSID= await info.getWifiBSSID();
            final wifiIP= await info.getWifiIP();
            final wifiGateway= await info.getWifiGatewayIP();
            final wifiSubnet= await info.getWifiSubmask();
             setState(() {
               nid=wifiName ?? 'غير متصل';
               bssid=wifiBSSID ?? 'غير معروف';
               ip=wifiIP ?? 'غير معروف';
               get=wifiGateway ?? 'غير معروف';
               sub =wifiSubnet ?? 'غير معروف';

             });
             @override
             void initState(){
               super.initState();
            }

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("معلومات الشبكة"),
        backgroundColor: Colors.blue,
        actions: [
          IconButton(
              onPressed: null,
              icon:Icon( Icons.refresh),
              tooltip: "تحديث معلومات",

          ),

        ],
      ),
      body: ListView(
        children: [
          _buildMainCard(),
          _buildDetailsSection(),
          ..._buildInfoList(),
        ],
      ),
    );
  }

  Widget _buildMainCard(){
    return Card(
      margin: EdgeInsets.all(16),
      color: Colors.green[50],
      child: Padding(padding: EdgeInsets.all(16),
      child: Column(
          children: [
            Icon(Icons.wifi,size: 64,color: Colors.green,),
            SizedBox(height: 16,),

            Text(
              wifiInfo["SSID"]!,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 8,),
            Text(
              wifiInfo['Security']!,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 16,),
            LinearProgressIndicator(
              value: _teSignalValue(wifiInfo['Signal Strength']!),
              backgroundColor:Colors.grey[300] ,
              valueColor: AlwaysStoppedAnimation<Color>(Colors.green),

            ),
            SizedBox(height: 8,),
            Text(
              wifiInfo['Signal Strength']!,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
              textAlign: TextAlign.center,

            ),

        ],
      ),
      ),
    );
  }

    Widget _buildDetailsSection(){
     return Padding(
         padding: EdgeInsets.fromLTRB(16, 8, 16, 8),
       child: Text(
         "تفاصيل الشبكة",
         style: TextStyle(
           fontSize: 18,
           fontWeight: FontWeight.bold,
         ) ,
       ),
     );
    }

    List<Widget> _buildInfoList(){
    List<Widget> widgets = [];

    var entries=wifiInfo.entries.where((ent)=>
        ent.key !='SSID'&&
        ent.key !='Security'&&
        ent.key !='Signal Strength'
    );
    for (var ent in entries){
      widgets.add(
        Card(
          margin: EdgeInsets.symmetric(horizontal: 16,vertical: 4),
          child: ListTile(
            title: Text(
              ent.key,
              style: TextStyle(fontWeight: FontWeight.w500) ,
            ),
            subtitle: Text(ent.value),
            trailing: IconButton(icon: Icon(Icons.copy,size: 20,color: Colors.grey,),
            onPressed: null,
              tooltip: "نسخ الى الحافظة",

          ),
        ),
        ),

      );
    }
return widgets;
    }

  double _teSignalValue(String signalText){
    if(signalText.contains("ضعيفة"))return 0.3;
    if(signalText.contains("متوسطة"))return 0.5;
    if(signalText.contains("قوية"))return 0.75;
    if(signalText.contains("ممتازة"))return 0.9;
    return 0.75;


  }
}


