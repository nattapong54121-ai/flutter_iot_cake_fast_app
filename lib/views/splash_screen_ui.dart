import 'package:flutter/material.dart';
import 'package:flutter_iot_cake_fast_app/views/cake_shop_list_ui.dart';

class SplashScreenUi extends StatefulWidget {
  const SplashScreenUi({super.key});

  @override
  State<SplashScreenUi> createState() => _SplashScreenUiState();
}

class _SplashScreenUiState extends State<SplashScreenUi> {
  @override
  void initState() {
    // 1. ต้องใส่ super.initState() เสมอ
    super.initState();

    // 2. หน่วงเวลา 3 วินาทีแล้วเปลี่ยนหน้า
    Future.delayed(const Duration(seconds: 3), () {
      // 3. เช็คก่อนว่าหน้าจอนี้ยังเปิดอยู่ไหม (ป้องกัน Error)
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            // 4. แก้ตัวสะกดจาก Cak เป็น Cake ให้ตรงกับชื่อคลาสในไฟล์ที่ import มา
            builder: (context) => const CakShopListUi(),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            // 5. ตรวจสอบชื่อไฟล์รูปในโฟลเดอร์ assets อีกครั้งว่าตรงกันไหม
            image: AssetImage("assets/images/bg_welcome.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: const Center(
          child: Column(
            mainAxisAlignment:
                MainAxisAlignment.center, // จัดให้อยู่กลางแนวตั้ง
            children: [
              SizedBox(height: 100),
              Text(
                "Cake Shop",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 238, 0, 0),
                ),
              ),
              SizedBox(height: 20), // ปรับระยะห่างให้พอดี
              Text(
                "Cake Call Fast",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 238, 0, 0),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
