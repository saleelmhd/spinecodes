import 'package:flutter/material.dart';
import 'package:spinecodes_store/screens/menu_screen.dart';
import 'package:spinecodes_store/screens/orderdetails.dart';
import 'package:spinecodes_store/screens/orders_screen.dart';
import 'package:spinecodes_store/screens/profile_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: Icon(Icons.arrow_back_ios,color: Colors.black,),
        automaticallyImplyActions: false,
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(''),
                      const Text(
                        "Green Valley Grocery",
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        "Fresh Vegetables Store",
                        style: TextStyle(color: Colors.white, fontSize: 14),
                      ),
                      Text(''),
                    ],
                  ),
                ), InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const MenuScreen(),
                      ),
                    );
                  },
                  child: const Icon(Icons.menu),
                ),
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ProfilePage(),
                      ),
                    );
                  },
                  child: const Icon(Icons.person_2_outlined),
                ),
              ],
            ),
          ],
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _StatCard(
                    title: "Scheduled",
                    count: "49",
                    color: const Color(0xFFFA5D0B),
                  ),
                  _StatCard(
                    title: "Orders",
                    count: "251",
                    color: const Color.fromARGB(255, 243, 165, 30),
                  ),
                  _StatCard(
                    title: "Completed",
                    count: "203",
                    color: Colors.green,
                  ),
                ],
              ),

              const SizedBox(height: 25),

              // Orders header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children:  [
                  Text(
                    "Orders",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                 InkWell(
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const OrdersScreen(),
      ),
    );
  },
  
                    
                    child: Text("View All", style: TextStyle(color: Colors.blue))),
                ],
              ),

              const SizedBox(height: 15),

              // Order list
              const OrderCard(
                store: "Green Valley Store",
                date: "24/11/2025, 04:30am",
              ),
              const OrderCard(
                store: "Fresh Harvest Market",
                date: "24/11/2025, 04:30am",
              ),
              const OrderCard(
                store: "The Veggie Patch",
                date: "24/11/2025, 04:30am",
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class OrderCard extends StatelessWidget {
  final String store;
  final String date;

  const OrderCard({super.key, required this.store, required this.date});

  @override
  Widget build(BuildContext context) {
    return InkWell(onTap: () {
         Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const Orderdetails(),
                      ),
                    );
    },
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              store,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
      
            _item('1', "Ridge gourd", "20 Kg"),
            _item('2', "Carrot", "15 Kg"),
            _item('3', "Cauliflower", "10 Kg"),
            _item('4', "Tomato", "20 Box"),
            _item('5', "Green chili", "15 Kg"),
      
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  date,
                  style: const TextStyle(color: Colors.grey, fontSize: 10),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _item(index, String name, String qty) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text("${index}. $name", style: const TextStyle(fontSize: 12)),
          Text(qty, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        ],
      ),
    );
  }
}

// ---------------- STATS CARD ----------------
class _StatCard extends StatelessWidget {
  final String title;
  final String count;
  final Color color;
  _StatCard({required this.title, required this.count, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.grey.shade200, blurRadius: 6)],
      ),
      child: Column(
        children: [
          Text(title, style: const TextStyle(color: Colors.white)),
          const SizedBox(height: 5),
          Text(
            count,
            style: const TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
