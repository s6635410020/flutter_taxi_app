import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TextEditingController distanceCtrl = TextEditingController();
  TextEditingController timeCtrl = TextEditingController();

  double totalFare = 0;
  double distanceFare = 0;
  double timeFare = 0;

  void calculateFare() {
    if (distanceCtrl.text.isEmpty || timeCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'กรุณากรอกข้อมูลให้ครบ',
            style: TextStyle(fontSize: 16),
          ),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    double distance = double.parse(distanceCtrl.text);
    double minutes = double.parse(timeCtrl.text);

    double total = 35;
    double distCharge = 0;

    if (distance > 1) {
      double remaining = distance - 1;

      List<Map<String, dynamic>> rates = [
        {"limit": 9, "rate": 6.5},
        {"limit": 10, "rate": 7.0},
        {"limit": 20, "rate": 8.0},
        {"limit": 20, "rate": 8.5},
        {"limit": 20, "rate": 9.0},
      ];

      for (var r in rates) {
        if (remaining <= 0) break;

        double used = remaining > r["limit"]
            ? r["limit"].toDouble()
            : remaining;

        distCharge += used * r["rate"];
        remaining -= used;
      }

      if (remaining > 0) {
        distCharge += remaining * 10.5;
      }
    }

    double tCharge = minutes * 3;
    total += distCharge + tCharge;

    setState(() {
      totalFare = total;
      distanceFare = distCharge;
      timeFare = tCharge;
    });
  }

  void clearData() {
    setState(() {
      distanceCtrl.clear();
      timeCtrl.clear();
      totalFare = 0;
      distanceFare = 0;
      timeFare = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFEDEDED),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              SizedBox(height: 40),

              Image.asset("assets/images/taxi.png", height: 140),

              SizedBox(height: 10),

              Text(
                "คำนวณค่าแท็กซี่",
                style: TextStyle(
                  fontSize: 29,
                  fontWeight: FontWeight.bold,
                  color: Colors.amber[800],
                ),
              ),

              SizedBox(height: 20),

              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 15,
                      offset: Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "ระยะทาง (กิโลเมตร)",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 6),
                    TextField(
                      controller: distanceCtrl,
                      keyboardType: TextInputType.number,
                      style: TextStyle(fontSize: 18),
                      decoration: InputDecoration(
                        hintText: "0.0",
                        hintStyle: TextStyle(fontSize: 18),
                        filled: true,
                        fillColor: Color(0xFFF2F2F2),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),

                    SizedBox(height: 16),

                    Text(
                      "เวลารถติด (นาที)",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 6),
                    TextField(
                      controller: timeCtrl,
                      keyboardType: TextInputType.number,
                      style: TextStyle(fontSize: 18),
                      decoration: InputDecoration(
                        hintText: "0",
                        hintStyle: TextStyle(fontSize: 18),
                        filled: true,
                        fillColor: Color(0xFFF2F2F2),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),

                    SizedBox(height: 20),

                    Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: ElevatedButton(
                            onPressed: calculateFare,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.teal,
                              foregroundColor: Colors.white,
                              padding: EdgeInsets.symmetric(vertical: 20),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: Text(
                              "คำนวณราคา",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),

                        SizedBox(width: 15),

                        Expanded(
                          flex: 1,
                          child: OutlinedButton(
                            onPressed: clearData,
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.red,
                              side: BorderSide(color: Colors.red),
                              padding: EdgeInsets.symmetric(vertical: 20),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: Text(
                              "ล้างค่า",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: 15),

              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Color(0xFF2F3640),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.25),
                      blurRadius: 10,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text(
                      "ค่าโดยสารโดยประมาณ",
                      style: TextStyle(fontSize: 18, color: Colors.white70),
                    ),

                    SizedBox(height: 10),

                    Text(
                      totalFare.toStringAsFixed(2),
                      style: TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        color: Colors.amber,
                      ),
                    ),

                    Text(
                      "บาท",
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),

                    SizedBox(height: 12),
                    Divider(color: Colors.white30),
                    SizedBox(height: 10),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "ค่าโดยสารระยะทาง",
                          style: TextStyle(fontSize: 16, color: Colors.white70),
                        ),
                        Text(
                          distanceFare.toStringAsFixed(2),
                          style: TextStyle(fontSize: 16, color: Colors.white),
                        ),
                      ],
                    ),

                    SizedBox(height: 6),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "ค่ารถติด (นาที)",
                          style: TextStyle(fontSize: 16, color: Colors.white70),
                        ),
                        Text(
                          timeFare.toStringAsFixed(2),
                          style: TextStyle(fontSize: 16, color: Colors.white),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20),

              Text(
                "ID: 6635410020",
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              ),
              Text(
                "NAME: Phakkawadee Sarawan",
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
