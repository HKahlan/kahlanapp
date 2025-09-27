//import 'package:flutter/material.dart';
//
// class DevicesScreen extends StatelessWidget {
//   const DevicesScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: Scaffold(
//         appBar: AppBar(
//           title: Text("Devices"),
//
//         ),
//         body: ListView.builder(
//           itemCount: 5,
//             itemBuilder: (context,index){
//             return Card(
//               child: ListTile(
//                 leading: Icon(Icons.computer),
//                 title: Text("Device ${index + 1}"),
//                 subtitle: Text("192.168.${index + 2}"),
//                 trailing: Icon(Icons.arrow_forward_ios),
//               ),
//             );
//             }
//
//
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
//import 'package:ping_discover_network/ping_discover_network.dart';
import 'package:network_info_plus/network_info_plus.dart';
import 'package:ping_discover_network_forked/ping_discover_network_forked.dart';

class DevicesScreen extends StatefulWidget {
  const DevicesScreen({super.key});

  @override
  State<DevicesScreen> createState() => _DevicesScreenState();
}

class _DevicesScreenState extends State<DevicesScreen> {
  final List<Map<String, String>> _devices = [];

  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _scanNetwork();
  }

  Future<void> _scanNetwork() async {

    final info = NetworkInfo();

    String? ip = await info.getWifiIP();
    String? subnet = await info.getWifiSubmask();

    if (ip == null || subnet == null) {
      setState(() {
        _isLoading = false;
      });
      return;
    }

    // استخراج subnet (مثلاً 192.168.1.*)
    final String baseIp = ip.substring(0, ip.lastIndexOf('.') + 1);

    final stream = NetworkAnalyzer.discover2(baseIp, 80, timeout: const Duration(milliseconds: 500));

    stream.listen((NetworkAddress addr) {
      if (addr.exists) {
        setState(() {
          _devices.add({
            "ip": addr.ip,
            "device": "جهاز متصل"
          });
        });
      }
    }).onDone(() {
      setState(() {
        _isLoading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Devices")),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _devices.isEmpty
          ? const Center(child: Text("لا يوجد أجهزة متصلة"))
          : ListView.builder(
        itemCount: _devices.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              leading: const Icon(Icons.computer),
              title: Text(_devices[index]["device"] ?? "جهاز"),
              subtitle: Text(_devices[index]["ip"] ?? ""),
              trailing: const Icon(Icons.arrow_forward_ios),
            ),
          );
        },
      ),
    );
  }
}