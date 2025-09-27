import 'dart:io';

import 'package:flutter/material.dart';


class PortScannerScreen extends StatefulWidget {
  const PortScannerScreen({super.key});

  @override
  State<PortScannerScreen> createState() => _PortScannerScreenState();
}

class _PortScannerScreenState extends State<PortScannerScreen> {
  final ipController = TextEditingController();
  final portRangeController = TextEditingController(); // إدخال نطاق المنافذ
  String results = "";

  get openPorts => null;
  //debugShowCheckedModeBanne: false;
  Future<void> scarnPorts() async {
    final ip = ipController.text.trim();
    final range = portRangeController.text.trim();

    if (ip.isEmpty || range.isEmpty || range.contains("-")) {
      setState(() {
        results = "الرجاء ادخال ip صحيح ونطاق منافذ مثل(1-1024)";
      });
      return;
    }
    final parts = range.split("-");
    final startPort = int.tryParse(parts[0]) ?? 1;
    final endPort = int.tryParse(parts[1]) ?? 1024;
    setState(() {
      results = "جاري الفحص على$ip من$startPort الى $endPort";
    });
    List<String> openPots = [];
    for (int port = startPort; port <= endPort; port++) {
      try {
        final socket = await Socket.connect(
          ip,
          port,
          timeout: Duration(milliseconds: 200),
        );
        openPots.add("port open $port");
        socket.destroy();
      } catch (_) {}
    }
    setState(() {
      results += openPorts.isEmpty
          ? "\n❌ لا توجد منافذ مفتوحة في هذا النطاق"
          : "\n${openPorts.join("\n")}";
    });
  }

  @override
  Widget build(BuildContext context) {

}
