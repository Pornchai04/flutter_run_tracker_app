import 'package:flutter/material.dart';
import 'package:flutter_run_tracker_app/views/show_all_run_ui.dart';

class SplashScreenUi extends StatefulWidget {
  const SplashScreenUi({super.key});

  @override
  State<SplashScreenUi> createState() => _SplashScreenUiState();
}

class _SplashScreenUiState extends State<SplashScreenUi> {
  @override
  void initState() {
    super.initState();
    //จำลองการโหลดข้อมูลหรือการทำงานที่ต้องใช้เวลานาน
    Future.delayed(Duration(seconds: 3), () {
      //หลังจากโหลดเสร็จแล้วให้ไปยังหน้าหลักของแอป
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => ShowAllRunUi()), //เปลี่ยนเป็นหน้าหลักของแอป
      );
    });
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF090359),
      body: Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, 
        children: [
          SizedBox(
            height: 250,
          ),
          Image.asset(
            'assets/images/1.png',
            width: 190,
            height: 190,
          ),
          SizedBox(
            height: 10,
          ),
          Text(
            'RUN TRACKER',
            style: TextStyle(
                fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          SizedBox(
            height: 20,
          ),
          CircularProgressIndicator(
            color: const Color.fromARGB(255, 42, 109, 255),
          ),
          SizedBox(
            height: 300,
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: Text(
              '   © 2026 RUN TRACKER \nCreated by Fluke SAU TEAM',
              style: TextStyle(fontSize: 16, color: const Color.fromARGB(255, 80, 79, 79)),
            ),
          )
        ]
        ),
      ),
    );
  }
}