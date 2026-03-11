import 'package:flutter/material.dart';
import 'package:flutter_iot_cake_fast_app/models/Cake_Shop.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';

class CakeShopDetailUi extends StatefulWidget {
  final CakeShop? cakeShopDetail;

  const CakeShopDetailUi({super.key, this.cakeShopDetail});

  @override
  State<CakeShopDetailUi> createState() => _CakeShopDetailUiState();
}

class _CakeShopDetailUiState extends State<CakeShopDetailUi> {
  // ฟังก์ชันโทรออก
  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    await launchUrl(launchUri);
  }

  // ฟังก์ชันเปิดเบราว์เซอร์/แอปภายนอก
  Future<void> _launchInBrowser(Uri url) async {
    if (!await launchUrl(
      url,
      mode: LaunchMode.externalApplication,
    )) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 255, 0, 0),
        title: Text(
          widget.cakeShopDetail?.name ?? 'Detail',
          style: const TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios_new),
          color: Colors.white,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(45.0),
          child: Center(
            child: Column(
              children: [
                // รูปภาพหลัก
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    "assets/images/${widget.cakeShopDetail!.image1}",
                    width: 120,
                    height: 120,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 20),
                // แถวรูปภาพรอง
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        "assets/images/${widget.cakeShopDetail!.image2}",
                        width: 120,
                        height: 120,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 20), // ปรับระยะห่างให้พอดี
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        "assets/images/${widget.cakeShopDetail!.image3}",
                        width: 120,
                        height: 120,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                // บัตรข้อมูลร้าน
                Card(
                  elevation: 4,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        ListTile(
                          leading: const Icon(FontAwesomeIcons.shop),
                          title: Text(widget.cakeShopDetail!.name!),
                        ),
                        ListTile(
                          leading: const Icon(FontAwesomeIcons.locationDot),
                          title: Text(widget.cakeShopDetail!.address!),
                        ),
                        ListTile(
                          onTap: () => _makePhoneCall(widget.cakeShopDetail!.phone!),
                          leading: const Icon(FontAwesomeIcons.phone, color: Colors.green),
                          title: Text(widget.cakeShopDetail!.phone!),
                        ),
                        ListTile(
                          onTap: () => _launchInBrowser(Uri.parse(widget.cakeShopDetail!.website!)),
                          leading: Icon(FontAwesomeIcons.globe, color: Colors.yellow[700]),
                          title: Text(widget.cakeShopDetail!.website!),
                        ),
                        ListTile(
                          onTap: () => _launchInBrowser(Uri.parse(widget.cakeShopDetail!.facebook!)),
                          leading: const Icon(FontAwesomeIcons.facebook, color: Colors.blue),
                          title: Text(widget.cakeShopDetail!.facebook!),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                // ส่วนแสดงแผนที่
                SizedBox(
                  width: MediaQuery.of(context).size.width,
                  height: 300, // เพิ่มความสูงให้เห็นชัดขึ้น
                  child: FlutterMap(
                    options: MapOptions(
                      initialCenter: LatLng(
                        double.parse(widget.cakeShopDetail!.latitude!),
                        double.parse(widget.cakeShopDetail!.longitude!),
                      ),
                      initialZoom: 15.0,
                    ),
                    children: [
                      TileLayer(
                        urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                        userAgentPackageName: 'com.example.app',
                      ),
                      MarkerLayer(
                        markers: [
                          Marker(
                            point: LatLng(
                              double.parse(widget.cakeShopDetail!.latitude!),
                              double.parse(widget.cakeShopDetail!.longitude!),
                            ),
                            child: InkWell(
                              onTap: () {
                                // แก้ไข URL สำหรับเปิด Google Maps ให้ถูกต้อง
                                String lat = widget.cakeShopDetail!.latitude!;
                                String lng = widget.cakeShopDetail!.longitude!;
                                String googleMapsUrl = 'https://www.google.com/maps/search/?api=1&query=$lat,$lng';
                                _launchInBrowser(Uri.parse(googleMapsUrl));
                              },
                              child: const Icon(
                                Icons.location_pin,
                                color: Colors.red,
                                size: 40,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}