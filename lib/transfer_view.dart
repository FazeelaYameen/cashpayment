import 'package:cash/tofriends.dart';
import 'package:flutter/material.dart';

class TransferPage extends StatelessWidget {
  const TransferPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xff5B2D8B),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text("Transfer"),
        centerTitle: true,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: Icon(Icons.help_outline),
          )
        ],
      ),

      body:Container(
        decoration:  const BoxDecoration(
          gradient: LinearGradient(begin: AlignmentGeometry.topLeft,end: Alignment(0.8,1),
           colors: <Color>[
              Color.fromARGB(255, 197, 180, 231),
              Color.fromARGB(255, 223, 160, 226),
              Color.fromARGB(255, 228, 161, 209),
              Color.fromARGB(255, 221, 156, 183),
              Color(0xffca485c),
              Color.fromARGB(255, 212, 171, 165),
              Color.fromARGB(255, 211, 180, 234),
              Color.fromARGB(255, 196, 247, 194),
            ], // Gr
        ),
      ),
      child:
      
      
      
       Column(
        children: [
          // ---------- TOP OPTIONS ----------
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Color.fromARGB(255, 227, 169, 222),
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(30),
              ),
            ),
            child: Row(
              children: [
                _transferOption(Icons.group, "Transfer to Friends",context),
                const SizedBox(width: 16),
                _transferOption(Icons.account_balance, "Transfer to Bank",context),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // ---------- LATEST TRANSFER ----------
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: const [
                Text(
                  "Latest Transfer",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 15),

                _transferTile(
                  name: "saba",
                  date: "Yesterday · 19:12",
                  amount: "Rp 200.000",
                ),
                _transferTile(
                  name: "ALI",
                  date: "May 31, 2023 · 09:13",
                  amount: "Rp 650.000",
                ),
                _transferTile(
                  name: "SANA",
                  date: "May 13, 2023 · 21:54",
                  amount: "Rp 1000.000",
                ),
                _transferTile(
                  name: "HADIA",
                  date: "April 27, 2023 · 20:29",
                  amount: "Rp 1200.000",
                ),
                _transferTile(
                  name: "ANUM",
                  date: "April 12, 2023 · 04:18",
                  amount: "Rp 4500.000",
                ),
              ],
            ),
          ),
        ],),
      ),
    );
  }

  // ---------- OPTION CARD ----------
  Widget _transferOption(IconData icon, String text,BuildContext context) {
    return Expanded(
      child: GestureDetector(
      onTap: () {
        // Transfer Friends Page kholne ke liye
        if (text == "Transfer to Friends") {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const TransferToFriendsPage(),
            ),
          );
        }
      },
      child: Container(
        height: 90,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: const Color(0xff5B2D8B)),
            const SizedBox(height: 8),
            Text(text, style: const TextStyle(fontWeight: FontWeight.w600)),
          ],
          ),    ),
      ),
    );
  }
}

// ---------- LIST TILE ----------
class _transferTile extends StatelessWidget {
  final String name;
  final String date;
  final String amount;

  const _transferTile({
    required this.name,
    required this.date,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const CircleAvatar(
        backgroundColor: Color(0xffEEE8F7),
        child: Icon(Icons.person, color: Color(0xff5B2D8B)),
      ),
      title: Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(date),
      trailing: Text(
        amount,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
      ),
    );
  }
}