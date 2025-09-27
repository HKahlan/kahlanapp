import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:AboutS() ,
    );
  }
}
class AboutS extends StatelessWidget {
  const AboutS({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: Text("About")
          ,),
     
          textAlign: TextAlign.center,
            ),),
      ),
    );
  }
}

