import 'package:flutter/material.dart';

class TransferSuccessPage extends StatelessWidget {
  const TransferSuccessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color.fromARGB(255, 197, 180, 231),
              Color.fromARGB(255, 223, 160, 226),
              Color.fromARGB(255, 228, 161, 209),
              Color.fromARGB(255, 221, 156, 183),
              Color(0xffca485c),
              Color.fromARGB(255, 212, 171, 165),
              Color.fromARGB(255, 211, 180, 234),
              Color.fromARGB(255, 196, 247, 194),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 30),

              // SUCCESS ICON
              const CircleAvatar(
                radius: 30,
                backgroundColor: Colors.green,
                child: Icon(Icons.check, color: Colors.white, size: 30),
              ),

              const SizedBox(height: 12),
              const Text(
                "Transfer Successful",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              const Text(
                "Your transaction was successful",
                style: TextStyle(color: Colors.white70),
              ),

              const SizedBox(height: 20),

              // WHITE CARD
              Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        const Text(
                          "Rp 200.000",
                          style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold),
                        ),

                        const SizedBox(height: 20),

                        const Text("Send to",
                            style: TextStyle(color: Colors.grey)),

                        const SizedBox(height: 10),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            CircleAvatar(
                              radius: 22,
                              backgroundColor: Color(0xffEEE8F7),
                              child: Icon(Icons.person,
                                  color: Color(0xff5B2D8B)),
                            ),
                            SizedBox(width: 10),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("SABA",
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold)),
                                Text("+62 12345678910",
                                    style:
                                        TextStyle(color: Colors.grey)),
                              ],
                            )
                          ],
                        ),
                        const SizedBox(height: 25),

                        const Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "Transaction Details",
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold),
                          ),
                        ),

                        const SizedBox(height: 15),

                        _detailRow("Payment", "Rp 200.000"),
                        _detailRow("Date", "January, 2026"),
                        _detailRow("Time", "20:32"),
                        _detailRow("Reference", "QOIU-0012-ADFE-2234"),
                        _detailRow("Fee", "Rp 2000"),

                        const Divider(height: 30),

                        _detailRow(
                          "Total Payment",
                          "Rp 200.000",
                          bold: true,
                          purple: true,
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // SHARE BUTTON
              OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.white),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30)),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 60, vertical: 14),
                ),
                child: const Text("Share",
                    style: TextStyle(color: Colors.white)),
              ),

              const SizedBox(height: 12),

              // BACK TO HOME
              ElevatedButton(
                onPressed: () {
                  Navigator.popUntil(context, (route) => route.isFirst);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xff5B2D8B),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30)),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 50, vertical: 14),
                ),
                child: const Text("Back to Home"),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _detailRow(String title, String value,
      {bool bold = false, bool purple = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style: const TextStyle(color: Colors.grey)),
          Text(
            value,
            style: TextStyle(
              fontWeight: bold ? FontWeight.bold : FontWeight.w500,
              color: purple ? const Color(0xff5B2D8B) : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}