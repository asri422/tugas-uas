import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'dart:math' as math;
import 'onboarding_screen2.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Tambahkan penanganan untuk navigasi setelah beberapa detik
    Future.delayed(Duration(seconds: 3), () {
      // Di sini Anda bisa menavigasi ke halaman berikutnya jika diperlukan
      // Contoh: Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomePage()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: Color(0xFF0096FF), // Biru cerah (Flat Blue)
        child: Column(
          children: [
            // Status bar hanya ditampilkan di perangkat mobile
            if (!kIsWeb)
              Container(
                height: MediaQuery.of(context).padding.top,
                padding: EdgeInsets.symmetric(horizontal: 16.0),
                alignment: Alignment.centerRight,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Icon(
                      Icons.signal_cellular_alt,
                      color: Colors.white,
                      size: 16,
                    ),
                    SizedBox(width: 8),
                    Icon(Icons.wifi, color: Colors.white, size: 16),
                    SizedBox(width: 8),
                    Icon(Icons.battery_full, color: Colors.white, size: 16),
                  ],
                ),
              ),
            if (!kIsWeb) SizedBox(height: 40),
            if (kIsWeb) SizedBox(height: 60),
            // Logo di tengah atas
            _buildLogo(),
            SizedBox(height: 60),
            // Teks "Welcome to"
            Text(
              "Welcome to",
              style: TextStyle(
                fontSize: 20,
                color: Colors.white,
                fontWeight: FontWeight.w400,
              ),
            ),
            SizedBox(height: 10),
            // Nama sekolah
            Text(
              "ISLAMIC BOARDING SCHOOL MIFTAHUL ULUM BETTET PAMEKASAN",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            Spacer(),
            // Navigasi bawah
            _buildBottomNavigation(),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return Container(
      width: 200,
      height: 200,
      child: CustomPaint(
        painter: GraduationCapPainter(),
        child: Center(
          child:
              Container(), // Kosongkan karena semua digambar di CustomPainter
        ),
      ),
    );
  }

  Widget _buildBottomNavigation() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Tombol Skip
          TextButton(
            onPressed: () {
              // Aksi saat tombol skip ditekan - navigasi ke halaman beranda
              Navigator.pushReplacementNamed(context, '/home');
            },
            child: Text(
              "Skip",
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
          ),
          // Indikator halaman
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                margin: EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
              ),
              Container(
                width: 8,
                height: 8,
                margin: EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.5),
                  shape: BoxShape.circle,
                ),
              ),
              Container(
                width: 8,
                height: 8,
                margin: EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.5),
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
          // Tombol Next
          ElevatedButton(
            onPressed: () {
              // Aksi saat tombol next ditekan - navigasi ke halaman onboarding kedua
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => OnboardingScreen2()),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.yellow,
              foregroundColor: Colors.black,
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            ),
            child: Text("Next", style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}

// Custom painter untuk membuat bentuk topi wisuda
class GraduationCapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint blackPaint = Paint()
      ..color =
          Color(0xFF000000) // Hitam pekat
      ..style = PaintingStyle.fill;

    Paint grayPaint = Paint()
      ..color =
          Color(0xFF333333) // Abu-abu tua untuk efek 3D
      ..style = PaintingStyle.fill;

    Paint goldPaint = Paint()
      ..color =
          Color(0xFFFFD700) // Warna emas
      ..style = PaintingStyle.fill;

    Paint redPaint = Paint()
      ..color =
          Color(0xFFDC143C) // Merah cerah
      ..style = PaintingStyle.fill;

    // Gambar papan datar bagian atas (persegi dalam perspektif)
    Path topSquare = Path();
    topSquare.moveTo(size.width * 0.3, size.height * 0.3); // Kiri atas
    topSquare.lineTo(size.width * 0.7, size.height * 0.3); // Kanan atas
    topSquare.lineTo(
      size.width * 0.8,
      size.height * 0.4,
    ); // Kanan bawah (dengan perspektif)
    topSquare.lineTo(
      size.width * 0.2,
      size.height * 0.4,
    ); // Kiri bawah (dengan perspektif)
    topSquare.close();
    canvas.drawPath(topSquare, blackPaint);

    // Gambar sisi samping kiri (untuk efek 3D)
    Path leftSide = Path();
    leftSide.moveTo(size.width * 0.3, size.height * 0.3);
    leftSide.lineTo(size.width * 0.2, size.height * 0.4);
    leftSide.lineTo(size.width * 0.2, size.height * 0.7);
    leftSide.lineTo(size.width * 0.3, size.height * 0.6);
    leftSide.close();
    canvas.drawPath(leftSide, grayPaint);

    // Gambar sisi samping kanan (untuk efek 3D)
    Path rightSide = Path();
    rightSide.moveTo(size.width * 0.7, size.height * 0.3);
    rightSide.lineTo(size.width * 0.8, size.height * 0.4);
    rightSide.lineTo(size.width * 0.8, size.height * 0.7);
    rightSide.lineTo(size.width * 0.7, size.height * 0.6);
    rightSide.close();
    canvas.drawPath(rightSide, grayPaint);

    // Gambar bagian bawah (dasar topi)
    Path bottom = Path();
    bottom.moveTo(size.width * 0.3, size.height * 0.6);
    bottom.lineTo(size.width * 0.7, size.height * 0.6);
    bottom.lineTo(size.width * 0.8, size.height * 0.7);
    bottom.lineTo(size.width * 0.2, size.height * 0.7);
    bottom.close();
    canvas.drawPath(bottom, blackPaint);

    // Gambar cap (bagian silinder tengah)
    Path cap = Path();
    cap.moveTo(size.width * 0.4, size.height * 0.55);
    cap.lineTo(size.width * 0.6, size.height * 0.55);
    cap.lineTo(size.width * 0.6, size.height * 0.65);
    cap.lineTo(size.width * 0.4, size.height * 0.65);
    cap.close();
    canvas.drawPath(cap, blackPaint);

    // Gambar garis emas horizontal di tengah cap
    Rect goldLine = Rect.fromLTWH(
      size.width * 0.4,
      size.height * 0.6,
      size.width * 0.2,
      size.height * 0.02,
    );
    canvas.drawRect(goldLine, goldPaint);

    // Gambar tali kuncir (tassel) di sisi kiri
    // Batang tali (emas)
    Rect tasselStem = Rect.fromLTWH(
      size.width * 0.25,
      size.height * 0.7,
      size.width * 0.02,
      size.height * 0.15,
    );
    canvas.drawRect(tasselStem, goldPaint);

    // Rumbai-rumbai (merah)
    for (int i = 0; i < 5; i++) {
      Path tasselStrand = Path();
      double startX = size.width * 0.24;
      double startY = size.height * 0.83;
      double endX = size.width * 0.22 + (i * size.width * 0.005);
      double endY = size.height * 0.9;

      tasselStrand.moveTo(startX, startY);
      tasselStrand.quadraticBezierTo(
        startX - size.width * 0.02 + (i * size.width * 0.01),
        startY + size.height * 0.05,
        endX,
        endY,
      );
      canvas.drawPath(tasselStrand, redPaint..strokeWidth = 2.0);
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
