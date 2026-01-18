import 'package:cash/transfersuccess.dart';
import 'package:flutter/material.dart';

class TransferToFriendsPage extends StatelessWidget {
  const TransferToFriendsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // --------- GRADIENT HEADER ----------
          Container(
            height: 260,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment(0.8, 1),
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
          ),

          // --------- CONTENT ----------
          SafeArea(
            child: Column(
              children: [
                // AppBar Row
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back,
                            color: Colors.white),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const Text(
                        "Transfer to Friends",
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold),
                      ),
                      const Icon(Icons.help_outline,
                          color: Colors.white),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Balance Row
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text("Your Balance",
                              style: TextStyle(
                                  color: Colors.white70, fontSize: 12)),
                          SizedBox(height: 6),
                          Text(
                            "Rp 24.321.900",
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: const [
                            Icon(Icons.add, size: 16, color: Colors.purple),
                            SizedBox(width: 6),
                            Text("Top Up",
                                style: TextStyle(
                                    color: Colors.purple,
                                                      
                                    fontWeight: FontWeight.bold)),
                          ],
                        ),
                      )
                    ],
                  ),
                ),

                const SizedBox(height: 30),



  ElevatedButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const TransferSuccessPage(),
          ),
        );
      },
      child: const Text("Confirm Transfer"),
    ),







                // --------- WHITE CARD ----------
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(30),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Container(
                            height: 5,
                            width: 40,
                            decoration: BoxDecoration(
                              color: Colors.grey[300],
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),

                        const SizedBox(height: 25),

                        // Phone Number
                        const Text("Input Phone Number",
                            style: TextStyle(color: Colors.grey)),
                        const SizedBox(height: 10),
                        TextField(
                          decoration: InputDecoration(
                            suffixIcon: const Icon(Icons.contacts),
                            enabledBorder: UnderlineInputBorder(
                              borderSide:
                                  BorderSide(color: Colors.grey.shade300),
                            ),
                          ),
                        ),

                        const SizedBox(height: 30),

                        // Amount
                        const Center(
                          child: Text("Set Amount",
                              style: TextStyle(fontSize: 16)),
                        ),
                        const SizedBox(height: 10),
                        const Center(
                          child: Text(
                            "Rp 0",
                            style: TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold),
                          ),
                        ),

                        const SizedBox(height: 30),

                        // Notes
                        const Text("Notes (Optional)",
                            style: TextStyle(fontWeight: FontWeight.w500)),
                        const SizedBox(height: 10),
                        TextField(
                          maxLines: 3,
                          decoration: InputDecoration(
                            hintText: "Write your notes here",
                            filled: true,
fillColor: Colors.grey.shade100,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),

                        const Spacer(),

                        // Button
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.grey.shade300,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25),
                              ),
                            ),
                            child: const Text(
                              "Proceed to Transfer",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}