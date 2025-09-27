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
    
        "This is a demo app built with Flutter to simulate "
            "a simple network scanner UI like Fing.\n\n"
            "For educational purposes only.",
          textAlign: TextAlign.center,
            ),),
      ),
    );
  }
}

