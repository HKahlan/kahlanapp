import 'package:flutter/material.dart';

class SpeedTestScreen extends StatelessWidget {
  const SpeedTestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SpeedT(),
    );
  }
}
class SpeedT extends StatelessWidget {
  const SpeedT({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Speed Test")
        ,),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.speed,size: 80,color: Colors.blue,),
            SizedBox(height: 16,),
            Text("Download:-Mbps"),
            Text("Upload:-Mbps"),
            SizedBox(height: 16,),
            Text("Press start to begin test.")
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){



      },
        child: Icon(Icons.play_arrow),
      ),
    );
  }
}

