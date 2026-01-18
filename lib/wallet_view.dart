import 'package:cash/tofriends.dart';
import 'package:cash/transfer_view.dart';
import 'package:flutter/material.dart';

class WalletPage extends StatelessWidget {
  const WalletPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 202, 185, 190),
      body: Stack(
        children: [
          _header(),

          DraggableScrollableSheet(
            initialChildSize: 0.45,
            minChildSize: 0.35,
            maxChildSize: 0.9,
            builder: (context, scrollController) {
              return Container(
                decoration: BoxDecoration( // ✅ const removed
                  color: Colors.white,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(30),
                  ),
                ),
                child: SingleChildScrollView(
                  controller: scrollController,
                  child: Column(
                    children: [
                      const SizedBox(height: 10),

                      // handle bar
                      Container(
                        height: 5,
                        width: 40,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: const Alignment(0.8, 1),
                            colors: const [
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
                          borderRadius: const BorderRadius.only(
                            bottomLeft: Radius.circular(30),
                            bottomRight: Radius.circular(30),
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),
                      _mainMenu(context),
                      const SizedBox(height: 20),
                      _paymentList(),
                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // ---------------- HEADER ----------------
  Widget _header() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: const [
                    Icon(Icons.account_balance_wallet, color: Colors.white),
                    SizedBox(width: 8),
                    Text(
                      "Cash Payment",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  
                )
              ],
            ),
            const SizedBox(height: 40),
            const Text("Your Balance",
                style: TextStyle(color: Colors.white70)),
            const SizedBox(height: 8),
            const Text(
              "Rp 60000",
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- MAIN MENU ----------------
  Widget _mainMenu(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text("Main Menu",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              Text("Edit Menu",
                  style: TextStyle(color: Colors.green, fontSize: 12)),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const TransferPage(),
                    ),
                  );
                },
                child: const _MenuIcon(Icons.swap_horiz, "Transfer"),
              ),
              const _MenuIcon(Icons.account_balance_wallet, "Top Up"),
              const _MenuIcon(Icons.download, "Withdraw"),
              const _MenuIcon(Icons.request_page, "Request"),
            ],
          ),
        ],
      ),
    );
  }

  // ---------------- PAYMENT LIST ----------------
  Widget _paymentList() {
    final items = [
      Icons.phone_android,
      Icons.flash_on,
      Icons.confirmation_number,
      Icons.school,
      Icons.favorite,
      Icons.trending_up,
      Icons.wifi,
      Icons.sports_esports,
      Icons.account_balance_wallet,
      Icons.water_drop,
      Icons.shopping_cart,
      Icons.podcasts,
    ];

    final labels = [
      "Pulsa & Data",
      "Electricity",
      "Online Ticket",
      "Education",
      "Insurance",
      "Invest",
      "Internet & TV",
      "Games",
      "E-Money",
      "Water",
      "E-Commerce",
      "Streaming",
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Payment List",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 15),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
              
            itemCount: items.length,
            gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              mainAxisSpacing: 15,
              crossAxisSpacing: 15,
            ),
            itemBuilder: (context, index) {
              return Column(
                children: [
                  CircleAvatar(
                    radius: 26,
                    backgroundColor: const Color(0xffEEE8F7),
                    child: Icon(items[index],
                        color: const Color(0xff5B2D8B)),
                  ),
                  const SizedBox(height: 6),
                  Text(labels[index],
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 11)),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

// ---------------- MENU ICON ----------------
class _MenuIcon extends StatelessWidget {
  final IconData icon;
  final String label;
  const _MenuIcon(this.icon, this.label);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          backgroundColor: const Color(0xffEEE8F7),
          child: Icon(icon, color: const Color(0xff5B2D8B)),
        ),
        const SizedBox(height: 6),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}