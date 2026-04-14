import 'package:flutter/material.dart';
import '../utils/rumus.dart';
import '../widgets/input_field.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedRumus = 'Luas Segitiga';

  final input1 = TextEditingController();
  final input2 = TextEditingController();

  double hasil = 0;

  void hitung() {
    double a = double.tryParse(input1.text) ?? 0;
    double b = double.tryParse(input2.text) ?? 0;

    if (selectedRumus == 'Luas Segitiga') {
      hasil = luasSegitiga(a, b);
    } else if (selectedRumus == 'Luas Kotak') {
      hasil = luasKotak(a);
    } else if (selectedRumus == 'Luas Lingkaran') {
      hasil = luasLingkaran(a);
    } else if (selectedRumus == 'Isi Tabung') {
      hasil = volumeTabung(a, b);
    }

    setState(() {});
  }

  String getLabel1() {
    if (selectedRumus == 'Luas Segitiga') return 'Alas';
    if (selectedRumus == 'Isi Tabung') return 'Jari-jari';
    if (selectedRumus == 'Luas Kotak') return 'Sisi';
    if (selectedRumus == 'Luas Lingkaran') return 'Jari-jari';
    return 'Input 1';
  }

  String getLabel2() {
    if (selectedRumus == 'Luas Segitiga') return 'Tinggi';
    if (selectedRumus == 'Isi Tabung') return 'Tinggi';
    return '';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: Text('GeoCalc Pro'),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // 🔷 CARD HASIL
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  Text('CURRENT CALCULATION'),
                  SizedBox(height: 10),
                  Text(
                    'Hasil: $hasil',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            // 🔽 DROPDOWN
            DropdownButtonFormField<String>(
              value: selectedRumus,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              items: [
                'Luas Segitiga',
                'Isi Tabung',
                'Luas Kotak',
                'Luas Lingkaran'
              ].map((e) {
                return DropdownMenuItem(value: e, child: Text(e));
              }).toList(),
              onChanged: (val) {
                setState(() {
                  selectedRumus = val!;
                });
              },
            ),

            SizedBox(height: 16),

            // 🔢 INPUT
            InputField(label: getLabel1(), controller: input1),

            if (selectedRumus == 'Luas Segitiga' ||
                selectedRumus == 'Isi Tabung')
              InputField(label: getLabel2(), controller: input2),

            Spacer(),

            // 🔘 BUTTON
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: hitung,
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text('Hitung', style: TextStyle(fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}